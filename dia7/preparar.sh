#!/usr/bin/env bash
# Prepara el escenario del día 7 en /srv/farolillo. Se puede repetir: lo deja como al principio.
set -e
ORIGEN="$(cd "$(dirname "$0")" && pwd)/datos"
DESTINO=/srv/farolillo
YO="$(id -un)"

# Permite usar sudo -u con otros usuarios dentro del codespace de clase
if [ "$YO" != root ] && [ ! -f /etc/sudoers.d/m01 ]; then
    echo "$YO ALL=(ALL) NOPASSWD:ALL" > /tmp/m01
    sudo visudo -cqf /tmp/m01 && sudo install -m 440 /tmp/m01 /etc/sudoers.d/m01
    rm -f /tmp/m01
fi

command -v ss >/dev/null || { sudo apt-get update -qq && sudo apt-get install -y -qq iproute2; }
sudo pkill -f "$DESTINO/servicio/actualizador.py" 2>/dev/null || true
getent group contabilidad >/dev/null || sudo groupadd contabilidad
for u in ana luis marta; do
    id "$u" >/dev/null 2>&1 || sudo useradd -m -s /bin/bash "$u"
done
sudo usermod -aG contabilidad ana
sudo usermod -aG contabilidad marta

sudo rm -rf "$DESTINO"
sudo mkdir -p "$DESTINO"
sudo cp -r "$ORIGEN/." "$DESTINO/"
sudo chown -R root:root "$DESTINO"
sudo find "$DESTINO" -type d -exec chmod 755 {} +
sudo find "$DESTINO" -type f -exec chmod 644 {} +

# Errores de permisos que hay que encontrar
sudo chown luis:luis "$DESTINO/direccion/nominas.csv"
sudo chown ana:contabilidad "$DESTINO/direccion/clave_ssh_ficticia"
sudo chmod 777 "$DESTINO/compartido"

# Zonas de trabajo del alumno
sudo chown -R "$YO" "$DESTINO/practica" "$DESTINO/scripts"

# Proceso que hay que localizar (se ejecuta con la cuenta luis)
sudo -u luis bash -c "nohup python3 $DESTINO/servicio/actualizador.py >/dev/null 2>&1 &"
sleep 1
echo "Escenario preparado en $DESTINO"
