andrewrothstein.age
===========================
![Build Status](https://github.com/andrewrothstein/ansible-age/actions/workflows/build.yml/badge.svg)

Installs [age](https://github.com/FiloSottile/age) -- a simple, modern and secure file encryption tool.

Requirements
------------

See [meta/main.yml](meta/main.yml)

Role Variables
--------------

See [defaults/main.yml](defaults/main.yml)

Dependencies
------------

See [meta/main.yml](meta/main.yml)

Example Playbook
----------------

```yml
- hosts: servers
  roles:
    - andrewrothstein.age
```

License
-------

MIT

Author Information
------------------

Andrew Rothstein <andrew.rothstein@gmail.com>
