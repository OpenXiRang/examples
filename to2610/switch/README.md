<div align="center">

<h1>to2610-switch</h1>

<a href="https://github.com/Tape-Out/xrspec"><img alt="spec" src="https://img.shields.io/badge/spec-v0.3-2E3440?style=flat-square"></a>
<img alt="lang" src="https://img.shields.io/badge/lang-BSV-4C6A92?style=flat-square">
<a href="LICENSE-MIT"><img alt="MIT" src="https://img.shields.io/badge/MIT-5E81AC?style=flat-square"></a>
<a href="LICENSE-APACHE"><img alt="Apache-2.0" src="https://img.shields.io/badge/Apache--2.0-6D8CB5?style=flat-square"></a>
<a href="LICENSE-MULAN"><img alt="MulanPSL-2.0" src="https://img.shields.io/badge/MulanPSL--2.0-8FC6D6?style=flat-square"></a>

<sub>Eight-port 100 Mbps Layer-2 Ethernet switch with MAC learning, VLAN support, and SPI management.</sub>

</div>

<hr>

<h3>Architecture</h3>

<div align="center">
<table>
<tr><th align="center" valign="middle"><small>Instance</small></th><th align="center" valign="middle"><small>IP</small></th><th align="center" valign="middle"><small>Base Address</small></th></tr>
<tr><td align="center" valign="middle"><small><code>sw0</code></small></td><td align="center" valign="middle"><small><code>eswitch</code></small></td><td align="center" valign="middle"><small><code>0x10000000</code></small></td></tr>
<tr><td align="center" valign="middle"><small><code>gpio0</code></small></td><td align="center" valign="middle"><small><code>gpio</code></small></td><td align="center" valign="middle"><small><code>0x10001000</code></small></td></tr>
<tr><td align="center" valign="middle"><small><code>mgmt</code></small></td><td align="center" valign="middle"><small><code>spis</code></small></td><td align="center" valign="middle"><small><code>-</code></small></td></tr>
</table>
</div>

<hr>

<h3>Usage</h3>

```console
$ ran lint to2610-switch
$ ran asic to2610-switch --no-run
```

<hr>

<h3>License</h3>

Licensed under [MIT](LICENSE-MIT), [Apache-2.0](LICENSE-APACHE), or [MulanPSL-2.0](LICENSE-MULAN).
