FROM emscripten/emsdk:3.1.43

ARG YANEURAOU_REV=master
RUN git init YaneuraOu && \
    cd YaneuraOu && \
    git remote add origin https://github.com/yaneurao/YaneuraOu.git && \
    git fetch --depth=1 origin ${YANEURAOU_REV} && \
    git checkout FETCH_HEAD

WORKDIR /work
