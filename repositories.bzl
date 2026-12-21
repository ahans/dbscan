"""Import third_party libraries."""

load("@bazel_tools//tools/build_defs/repo:http.bzl", "http_archive")
load("@bazel_tools//tools/build_defs/repo:utils.bzl", "maybe")

def dbscan_dependencies():
    maybe(
        http_archive,
        name = "rules_python",
        sha256 = "44e988b012873b47c710f53bfcd561e023f90417eb2991da61cf9205e2f16f6a",
        strip_prefix = "rules_python-2.5.2",
        url = "https://github.com/bazel-contrib/rules_python/releases/download/2.5.2/rules_python-2.5.2.tar.gz",
    )

    maybe(
        http_archive,
        name = "nanobench",
        build_file = "@dbscan//third_party:nanobench.BUILD.bazel",
        sha256 = "53a5a913fa695c23546661bf2cd22b299e10a3e994d9ed97daf89b5cada0da70",
        strip_prefix = "nanobench-4.3.11",
        urls = [
            "https://github.com/martinus/nanobench/archive/refs/tags/v4.3.11.tar.gz",
        ],
    )

    maybe(
        http_archive,
        name = "pybind11",
        build_file = "@dbscan//third_party:pybind11.BUILD.bazel",
        sha256 = "832e2f309c57da9c1e6d4542dedd34b24e4192ecb4d62f6f4866a737454c9970",
        strip_prefix = "pybind11-2.10.4",
        urls = ["https://github.com/pybind/pybind11/archive/refs/tags/v2.10.4.tar.gz"],
    )
