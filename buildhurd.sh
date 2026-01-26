#!/bin/bash

if [ -d hotspot/agent ]; then
  mv hotspot/agent hotspot/agent.disabled
fi

if [ ! -d apache-ant-1.7.1 ]; then
  wget -c https://archive.apache.org/dist/ant/binaries/apache-ant-1.7.1-bin.tar.gz
  tar -xf apache-ant-1.7.1-bin.tar.gz
fi

unset JAVA_HOME
export LANG=C

JDK_TO_BUILD_WITH=$(realpath ../jdk6/build/linux-x86/langtools/dist/bootstrap)
export ALT_BOOTDIR=${JDK_TO_BUILD_WITH}
export ALT_JDK_IMPORT_PATH=${JDK_TO_BUILD_WITH} 

source ./jdk/make/jdk_generic_profile.sh

make ANT_HOME=$(realpath apache-ant-1.7.1) GENERATE_DOCS=false BUILD_JAXWS=false BUILD_JAXP=false BUILD_CORBA=false BUILD_JDK=true BUILD_LANGTOOLS=true ALSA_CHECK=newer SKIP_FREETYPE_CHECK=true EXTRA_CXXFLAGS="-fpermissive" EXTRA_CFLAGS="-fpermissive" USE_PRECOMPILED_HEADER=0 INCLUDE_TRACE=0 COMPILER_WARNINGS_FATAL=false ALT_SDT_H=/nowhere ARCH=x86 ARCH_DATA_MODEL=64 LP64=1 LIBARCH=amd64 PLATFORM=linux BOOT_VER=1.5.0 FT2_CFLAGS="$(pkg-config --cflags freetype2)" FT2_LIBS="$(pkg-config --libs freetype2)" STATIC_CXX=false NO_DOCS=true DEBUG_CLASSFILES=true DEBUG_BINARIES=true STRIP_POLICY=no_strip FULL_DEBUG_SYMBOLS=1 debug_build
