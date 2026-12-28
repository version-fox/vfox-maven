# Versions

[中文](zh-CN/versions.md) | [English](versions.md)

`vfox search maven` lists Maven 1 to 4 releases with a `maven-<major>/<version>/` directory. The stable releases come first, newest first, and the pre-releases follow, newest first. The list is read from two places:

- [dlcdn.apache.org](https://dlcdn.apache.org/maven/), the mirror network that lists the current releases;
- [archive.apache.org](https://archive.apache.org/dist/maven/), which also keeps older releases.

A release that both have is listed once. Maven 4 pre-releases, such as `4.0.0-rc-7`, are listed as well.

Some older releases are available only as files in the [binaries/](https://archive.apache.org/dist/maven/binaries/) directory at archive.apache.org. The plugin skips that directory, so `vfox search maven` omits those releases. For example, `vfox install maven@2.0.9` and `vfox install maven@3.0.3` fail because the plugin looks for checksums under the version directory.

Versions are compared the way Maven's own releases come, not as text: `3.10.1` is newer than `3.9.16`, `4.0.0` is newer than `4.0.0-rc-7`, and `4.0.0-alpha-10` is newer than `4.0.0-alpha-2`.

## Installing a version

A version installs under the name it has in the list:

```bash
vfox install maven@3.10.1
vfox install maven@3.0.5
```

`latest` names the first release of that list, so `vfox install maven@latest` installs the newest stable release. A pre-release installs by its name, as in `vfox install maven@4.0.0-rc-7`.

The archive comes from dlcdn.apache.org when that lists the release, and from archive.apache.org otherwise. Maven 2 to 4 lay out their archives the same way: `maven-<major>/<version>/binaries/apache-maven-<version>-bin.tar.gz`, with one exception. Maven 2.0.11 is installed from its `apache-maven-2.0.11-bin.zip`, because its `tar.gz` has a stray zero block that vfox's unpacker rejects.

## Using a version

`vfox use` uses the release installed under the name as typed. Otherwise it uses the newest installed release that the spec names, in the order above: with 4.0.0-alpha-2 and 4.0.0-alpha-13 installed, `maven@4` uses 4.0.0-alpha-13. A spec names whole parts, so `3.1` does not name `3.10.1`. When no installed release fits, vfox reports the version as not installed, and does not install it.

```bash
vfox use --global maven@4
```

The plugin sets `M2_HOME` to the selected Maven directory and puts its `bin` directory on `PATH`. Maven 2 and Maven 3.0 through 3.3 use `M2_HOME` to decide which release to start.

After you leave a project, [vfox can leave `M2_HOME` pointing at the project's Maven](https://github.com/version-fox/vfox/issues/1007) even if the variable was unset before you entered. Before running an older Maven outside vfox, unset the variable or restore its previous value.

## Checksums

Apache publishes a checksum file beside each archive: `.sha512` for most releases, and `.sha1` or `.md5` for the older ones. The plugin reads the strongest file that exists at the source it chose, and gives its digest to vfox. vfox checks the download against it, and the install stops if the two differ.

## Maven 1

The plugin lists only 1.1 for Maven 1 because it is the only release with a directory under [maven-1/](https://archive.apache.org/dist/maven/maven-1/). Its archive is `maven-1/1.1/binaries/maven-1.1.tar.gz`, its only checksum is a `.md5` that writes the digest in byte pairs after the file name, and its command is `maven`.

Maven 1.1 runs on JDK 8 only. Its launcher passes `-Djava.endorsed.dirs`, which JDK 9 and later refuse, and it needs the JDK rather than the JRE, because it reads `lib/tools.jar`. Point `JAVA_HOME` at a JDK 8 before you run it.
