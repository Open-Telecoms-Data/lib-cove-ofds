Lib CoVE OFDS |release|
=======================

.. include:: ../README.rst

Installation
------------

Lib CoVE OFDS depends on GDAL, which needs its C++ library [installing on your system](https://gdal.org/en/stable/download.html). e.g. on Ubuntu

.. code-block:: bash

    sudo apt install libgdal-dev

Then you can install libcoveofds with pip:

.. code-block:: bash

    pip install libcoveofds

You may also need a specific version of the GDAL python package, to match the C++ library. e.g. for Ubuntu 26.04:

.. code-block:: bash

    pip install libcoveofds GDAL==3.12.2

Be aware that pulling in an old version of GDAL with pip may have security implications. You may prefer to use docker instead.

Using Docker
^^^^^^^^^^^^

Create the docker image:

.. code-block:: bash

    git clone https://github.com/Open-Telecoms-Data/lib-cove-ofds.git
    cd lib-cove-ofds
    docker build -t libcoveofds .

Run the commandline with docker, mounting the current directory at /app:

.. code-block:: bash

    docker run --rm --mount type=bind,src=.,dst=/app libcoveofds libcoveofds jsontogpkg /app/tests/fixtures/pythonvalidate/basic_1.input.json /app/out.gpkg


Usage
-----

Lib CoVE OFDS can be used either via its :doc:`command-line interface <cli>` or as a :doc:`Python API <api>`.

Contents
--------

.. toctree::
   :maxdepth: 2

   cli.rst
   api.rst
   checks.rst
   additional_fields.rst
   contributing.rst
