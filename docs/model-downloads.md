# Hugging Face model downloads from mainland China

On 2026-12-23, [Hugging Face’s domain list](https://huggingface.co/.well-known/meta.json) included
`huggingface.cn` under `hubDomains`. The [site root](https://huggingface.cn/) redirected to
`huggingface.co` in this check. Neither the list nor the redirect confirms an official mainland
mirror or CDN edge.

A direct range request for
[Qwen2.5-0.5B-Instruct](https://huggingface.co/Qwen/Qwen2.5-0.5B-Instruct) through `hf-mirror.com`
redirected to `cas-bridge.xethub.hf.co` on the same date. `hf-mirror.net` served the range itself.
The `.cn` Hub URL redirected to `huggingface.co`, which timed out on this connection. These paths
can vary by file and network.

The
[Hub download guide](https://huggingface.co/docs/hub/en/models-downloading#downloading-behind-a-proxy-or-firewall)
lists `huggingface.co` for metadata and redirects. Xet uses `cas-server` and `transfer` under both
`xethub.hf.co` and `xethub-eu.hf.co`. File downloads can also reach separate CDN hosts. Check the
full transfer path before choosing a route.

[HF-Mirror](https://hf-mirror.com/) documents `HF_ENDPOINT=https://hf-mirror.com`. Its
[privacy policy](https://hf-mirror.com/privacy-en.html#service) says it operates independently and
receives any access token the client sends. Keep authenticated downloads on the official Hub. For
public downloads through the mirror, omit explicit tokens and
[disable implicit credentials](https://huggingface.co/docs/huggingface_hub/en/package_reference/environment_variables#hfhubdisableimplicittoken)
with `HF_HUB_DISABLE_IMPLICIT_TOKEN=1`.
