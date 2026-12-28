FROM tomcat:9-jdk8-temurin AS build

COPY WEB-INF/classes/ /build/classes/
COPY WEB-INF/lib/ /build/lib/
COPY WEB-INF/src/com/portfolio/controller/CertificateController.java /build/CertificateController.java
RUN javac -encoding UTF-8 -cp "/usr/local/tomcat/lib/servlet-api.jar:/build/lib/*:/build/classes" \
    -d /build/classes /build/CertificateController.java

FROM tomcat:9-jdk8-temurin

RUN rm -rf /usr/local/tomcat/webapps/ROOT \
    && mkdir -p /usr/local/tomcat/webapps/ROOT/WEB-INF \
    && printf '\norg.apache.catalina.core.ContainerBase.[Catalina].[localhost].handlers = 2localhost.org.apache.juli.AsyncFileHandler, java.util.logging.ConsoleHandler\n' >> /usr/local/tomcat/conf/logging.properties

COPY index.jsp /usr/local/tomcat/webapps/ROOT/
COPY assets/ /usr/local/tomcat/webapps/ROOT/assets/
COPY WEB-INF/web.xml /usr/local/tomcat/webapps/ROOT/WEB-INF/
COPY --from=build /build/classes/ /usr/local/tomcat/webapps/ROOT/WEB-INF/classes/
COPY WEB-INF/lib/ /usr/local/tomcat/webapps/ROOT/WEB-INF/lib/
COPY WEB-INF/views/ /usr/local/tomcat/webapps/ROOT/WEB-INF/views/

ENV PORT=10000
EXPOSE 10000

CMD ["sh", "-c", "sed -i \"s/port=\\\"8080\\\"/port=\\\"${PORT:-10000}\\\"/\" /usr/local/tomcat/conf/server.xml && exec catalina.sh run"]
