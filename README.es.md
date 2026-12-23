# SlimStrip

[English](README.md)

Addon para WoW Forever (cliente 1.60, Interface 16001), hecho por [GG Forge](https://gg-forge.com/?ref=slimstrip). En inglés, español y portugués.

Una línea fina con tu oro, la durabilidad de tu pieza más gastada, los huecos libres, los FPS y la latencia. Se pone amarilla y roja cuando algo necesita atención.

## Uso
- Arrástrala para moverla. Clic derecho o `/strip`: elige qué enseña y fíjala.
- Al pasar el ratón: tu oro exacto y lo que has ganado o gastado en la sesión.

El botón del minimapa abre las opciones; ahí mismo se puede quitar.

## Ligero
El oro, la durabilidad y las bolsas solo se actualizan cuando cambian. Los FPS y la latencia se leen cada 2 segundos, y nada si los ocultas. La ventana de opciones se crea la primera vez que se abre.

## Desarrollo
```
cd tools && npm ci && cd ..
node tools/check.js
node tools/test.js
```
Se publica subiendo un tag `vX.Y.Z` (ver `docs/publicar.md`).
