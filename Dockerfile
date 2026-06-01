ARG SVC

FROM node:20 AS build
ARG SVC
COPY --from=api . api/typescript
RUN echo "This should been optimized away $SVC"


FROM build AS runtime

COPY --from=build /bin/ /web/dist