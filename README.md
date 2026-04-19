REST API
========

[![pipeline status](https://gitlab.com/fiuba-memo2/parejas-20261/pareja_13/badges/main/pipeline.svg)](https://gitlab.com/fiuba-memo2/parejas-20261/pareja_13/commits/main)

Miembros del equipo:

* Franco Lighterman Reismann
* Alejo Ordoñez

Estilo de _Pair Programming_
_Ping-Pong_, variando entre implementaciones de afuera para adentro, cuando el camino no era del todo claro, y de adentro para afuera, en el caso contrario. Por otra parte, nos tomamos ciertas libertades creativas sólo cuando alguno de nosotros terminó algo muy rápido después de que el otro estuviera bastante tiempo trabajando; como se recomienda en el artículo *On Pair Programming* de Birgitta Böckeler y Nina Siessegger.

Este proyecto está basado en:

* Sinatra (micro framework web) y Sequel (componente de acceso datos)
* PostgreSQL (base de datos relacional)

Por otro lado a nivel desarrollo tiene:

* Pruebas con Gherkin/Cucumber
* Pruebas con Rspec
* Medición de cobertura con SimpleCov
* Verificación de estilos con Rubocop
* Automatización de tareas de Rake

Tareas habituales
-----------------

Inicialmente hay que instalar las dependencias:

    bundle install

Luego para ejecutar test (cucumber + rspec) y linter (rubocop):

    bundle exec rake

Finalmente para ejecutar la aplicación (ejecución de migrations y web):    

    ./start_app.sh

