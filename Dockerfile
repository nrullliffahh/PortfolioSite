FROM tomcat:9-jdk8-temurin

RUN rm -rf /usr/local/tomcat/webapps/ROOT \
    && mkdir -p /usr/local/tomcat/webapps/ROOT/WEB-INF

COPY index.jsp /usr/local/tomcat/webapps/ROOT/
COPY assets/ /usr/local/tomcat/webapps/ROOT/assets/
COPY WEB-INF/web.xml /usr/local/tomcat/webapps/ROOT/WEB-INF/
COPY WEB-INF/classes/ /usr/local/tomcat/webapps/ROOT/WEB-INF/classes/
COPY WEB-INF/lib/ /usr/local/tomcat/webapps/ROOT/WEB-INF/lib/
COPY WEB-INF/views/ /usr/local/tomcat/webapps/ROOT/WEB-INF/views/

ENV PORT=10000
EXPOSE 10000

CMD ["sh", "-c", "sed -i \"s/port=\\\"8080\\\"/port=\\\"${PORT:-10000}\\\"/\" /usr/local/tomcat/conf/server.xml && exec catalina.sh run"]
