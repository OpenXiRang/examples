<div align="center">

<h1>soc-amp</h1>

<a href="https://github.com/Tape-Out/xrspec"><img alt="spec" src="https://img.shields.io/badge/spec-v0.3-2E3440?style=flat-square"></a>
<img alt="lang" src="https://img.shields.io/badge/lang-BSV-4C6A92?style=flat-square">
<img alt="bus" src="https://img.shields.io/badge/bus-apb4-5E81AC?style=flat-square">
<a href="LICENSE-MIT"><img alt="MIT" src="https://img.shields.io/badge/MIT-5E81AC?style=flat-square"></a>
<a href="LICENSE-APACHE"><img alt="Apache-2.0" src="https://img.shields.io/badge/Apache--2.0-6D8CB5?style=flat-square"></a>
<a href="LICENSE-MULAN"><img alt="MulanPSL-2.0" src="https://img.shields.io/badge/MulanPSL--2.0-8FC6D6?style=flat-square"></a>

<sub>Heterogeneous big.LITTLE AMP SoC combining a cached Sv32 Linux core and a minimal M-mode RTOS core.</sub>

</div>

<hr>

<h3>Architecture</h3>

<div align="center">
<table>
<tr><th align="center" valign="middle"><small>Instance</small></th><th align="center" valign="middle"><small>IP</small></th><th align="center" valign="middle"><small>Base Address</small></th></tr>
<tr><td align="center" valign="middle"><small><code>cpu_big</code></small></td><td align="center" valign="middle"><small><code>rvcore</code></small></td><td align="center" valign="middle"><small><code>-</code></small></td></tr>
<tr><td align="center" valign="middle"><small><code>l1i</code></small></td><td align="center" valign="middle"><small><code>cache</code></small></td><td align="center" valign="middle"><small><code>0x1000C000</code></small></td></tr>
<tr><td align="center" valign="middle"><small><code>l1d</code></small></td><td align="center" valign="middle"><small><code>cache</code></small></td><td align="center" valign="middle"><small><code>0x1000D000</code></small></td></tr>
<tr><td align="center" valign="middle"><small><code>cpu_rt</code></small></td><td align="center" valign="middle"><small><code>rvcore</code></small></td><td align="center" valign="middle"><small><code>-</code></small></td></tr>
<tr><td align="center" valign="middle"><small><code>mem</code></small></td><td align="center" valign="middle"><small><code>sram</code></small></td><td align="center" valign="middle"><small><code>0x80000000</code></small></td></tr>
<tr><td align="center" valign="middle"><small><code>uart0</code></small></td><td align="center" valign="middle"><small><code>uart</code></small></td><td align="center" valign="middle"><small><code>0x10001000</code></small></td></tr>
<tr><td align="center" valign="middle"><small><code>clint</code></small></td><td align="center" valign="middle"><small><code>aclint</code></small></td><td align="center" valign="middle"><small><code>0x02000000</code></small></td></tr>
<tr><td align="center" valign="middle"><small><code>plic0</code></small></td><td align="center" valign="middle"><small><code>aplic</code></small></td><td align="center" valign="middle"><small><code>0x0C000000</code></small></td></tr>
<tr><td align="center" valign="middle"><small><code>ipc</code></small></td><td align="center" valign="middle"><small><code>mbox</code></small></td><td align="center" valign="middle"><small><code>0x10009000</code></small></td></tr>
</table>
</div>

<hr>

<h3>Usage</h3>

```console
$ ran lint soc-amp
$ ran test soc-amp
$ ran build soc-amp --no-synth
```

<hr>

<h3>License</h3>

Licensed under [MIT](LICENSE-MIT), [Apache-2.0](LICENSE-APACHE), or [MulanPSL-2.0](LICENSE-MULAN).
