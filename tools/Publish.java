import java.io.IOException;
import java.io.OutputStream;
import java.nio.file.*;
import java.nio.file.attribute.FileTime;
import java.security.MessageDigest;
import java.time.LocalDate;
import java.util.*;
import java.util.stream.Stream;
import java.util.zip.ZipEntry;
import java.util.zip.ZipOutputStream;

/**
 * Publishes the book's models as one zip.
 *
 * <pre>
 *   java tools/Publish.java [version] [--out DIR] [--site DIR]
 * </pre>
 *
 * Writes DIR/KerMLColoringBook-models-VERSION.zip (default DIR: dist, default VERSION: today's date)
 * and a .sha256 file next to it. With --site, also copies the zip into the site as
 * downloads/KerMLColoringBook-models.zip, the name the web page links to.
 *
 * The zip holds models/ (one folder per stop), README.md and LICENSE, under a top folder
 * KerMLColoringBook-models-VERSION/. Entries are sorted and stamped with one fixed time,
 * so the same files always give the same zip.
 *
 * Needs only a JDK 17 or newer (single-file source launch). Run it from the repository root.
 */
public class Publish {
    static final FileTime STAMP = FileTime.from(java.time.Instant.parse("2026-01-01T00:00:00Z")); // fixed, so builds repeat

    public static void main(String[] args) throws Exception {
        String version = LocalDate.now().toString();
        Path out = Paths.get("dist");
        Path site = null;
        for (int i = 0; i < args.length; i++) {
            switch (args[i]) {
                case "--out" -> out = Paths.get(args[++i]);
                case "--site" -> site = Paths.get(args[++i]);
                default -> version = args[i];
            }
        }
        Path root = Paths.get("").toAbsolutePath();
        if (!Files.isDirectory(root.resolve("models"))) {
            System.err.println("Run from the repository root: no models/ folder here.");
            System.exit(1);
        }
        List<Path> files = new ArrayList<>();
        try (Stream<Path> s = Files.walk(root.resolve("models"))) {
            s.filter(Files::isRegularFile).forEach(files::add);
        }
        for (String extra : List.of("README.md", "LICENSE")) {
            if (Files.exists(root.resolve(extra))) files.add(root.resolve(extra));
        }
        files.sort(Comparator.comparing(p -> root.relativize(p).toString().replace('\\', '/')));

        String top = "KerMLColoringBook-models-" + version;
        Files.createDirectories(out);
        Path zip = out.resolve(top + ".zip");
        int models = 0;
        try (OutputStream os = Files.newOutputStream(zip); ZipOutputStream z = new ZipOutputStream(os)) {
            for (Path f : files) {
                String name = top + "/" + root.relativize(f).toString().replace('\\', '/');
                ZipEntry e = new ZipEntry(name);
                e.setLastModifiedTime(STAMP);
                z.putNextEntry(e);
                Files.copy(f, z);
                z.closeEntry();
                if (name.endsWith(".kerml") || name.endsWith(".sysml")) models++;
            }
        }
        String sha = sha256(zip);
        Files.writeString(out.resolve(top + ".zip.sha256"), sha + "  " + zip.getFileName() + "\n");
        System.out.printf("%s: %d models, %d files, %,d bytes%nsha256 %s%n", zip, models, files.size(), Files.size(zip), sha);

        if (site != null) {
            Path dl = site.resolve("downloads");
            Files.createDirectories(dl);
            Files.copy(zip, dl.resolve("KerMLColoringBook-models.zip"), StandardCopyOption.REPLACE_EXISTING);
            Files.writeString(dl.resolve("version.txt"), version + "\n" + models + " models\n");
            System.out.println("copied to " + dl.resolve("KerMLColoringBook-models.zip"));
        }
    }

    static String sha256(Path p) throws IOException {
        try {
            byte[] d = MessageDigest.getInstance("SHA-256").digest(Files.readAllBytes(p));
            StringBuilder b = new StringBuilder();
            for (byte x : d) b.append(String.format("%02x", x));
            return b.toString();
        } catch (java.security.NoSuchAlgorithmException e) {
            throw new IOException(e);
        }
    }
}
