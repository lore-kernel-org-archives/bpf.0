Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797522228;
	b=BdlpzhINXsqGar1KHpr/9WPpkFH8HLMKIQiSGlKFmyMbv6gb/WRb6R/PR7fd/8S6UBd+
	 0Fae+C4yGIcM/Tl637IJulu5esHyx5mLtWjnaLzSoIWhCiKUJWDN3oovYjuIV8+8mSbB5
	 p+b0nmxorKp04APg8SXosTNzjO7g4aRotLu34CICUlaiAefS+qC9YTVjEKBhP6Rt5wOwB
	 eK8iSp3bzK9f4sroUPwgSTfRvSmc8jkcSdBP41dhE3UB/eKlato5HT2Q3SZwjXPc2I6UB
	 ZQ4p58mSl3OS7NpgCh5k16OW8OKnTP+1t204uwYHq/SqIW3AgeVL/32xZrsMA22p6ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797522228;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=H160rIoO8cEogdYGUsdUNPh/qQukSwDmJpGnPiMP10E=;
	b=hMVIU8ls58ZSvQj/ox40CuUXsJ4PmIRUZUzNRjoVKptGxQNWyKYvXrX4thssf8efluXT
	 fXophYugkmP1gVx9kWn92KGpAG/7uB60IEZ7rjbLhf2aBgazpzmXAaLTv9oCQTfw4rw1i
	 1lQ4m2Za84fQ/rGcn4YzLAk5OQRAlQm3cRvEtSYqwKsh78m5haSGXTOBGlp3ZqrdqeZ5n
	 MU8rYO/JIzr2axxKePpdLRmfY8ekDoPTEC7lAkHwnCVTBDEngdx86gOCMyiEs7BiE0bSL
	 gsJWBCyTpAGDaiXIyb87pJpJSBYsAjEgglAENK0gk4NZForpEA5q1ri6IPWBKaDZlHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="EYjQ/7xq";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43CC3606A31D;
	Thu, 17 Dec 2026 15:43:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EYjQ/7xq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED4CC1F000D9;
	Thu, 17 Dec 2026 15:43:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797522227;
	bh=H160rIoO8cEogdYGUsdUNPh/qQukSwDmJpGnPiMP10E=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=EYjQ/7xqCZ1dw8nXbThzPMETvjHHA+PdVjio+R8LTBvlF4qsuMKD+YAEbfVXpeEMI
	 3xwsrFNLiatpAXpa+jpDFPVeXHNT+Tj5p10xEP9alq2I0HUDsTlK6F4YsnigSfy+Dj
	 Fz6cksiV1WNyX6CkfMeYL30IsyLUR8U6Wb46ZdtVuYBZBHEDYGZncLN2iuTh0Y7zg5
	 S9pkctkPmllSIcyOLqxc+sC0/0n0q8DxJttOx4ljztvfs3IQSVhMxLivwuu/y4C4gt
	 PKGRMzRvoTu08r5vsfyvQ8jDttKDWnL1iwNljZk5mI0nSNVhgiciKVWCRmiBrNE6N8
	 5aB91PcUObKHw==
Content-Type: multipart/mixed; boundary="===============1749706049805798404=="
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <de1cf6e8f3346f13362d7d958d24a96f4868ebe5ec4dc4f843d2ff2c74fa7d37@mail.kernel.org>
In-Reply-To: <20261217-drop_kprobe_samples-v1-5-561ac9b1a3b9@bootlin.com>
References: <20261217-drop_kprobe_samples-v1-5-561ac9b1a3b9@bootlin.com>
Subject: Re: [PATCH bpf-next 5/8] samples/bpf: drop the tracex4 sample
From: bot+bpf-ci@kernel.org
To: alexis.lothore@bootlin.com,ast@kernel.org,daniel@iogearbox.net,andrii@kernel.org,eddyz87@gmail.com,memxor@gmail.com,martin.lau@linux.dev,song@kernel.org,yonghong.song@linux.dev,jolsa@kernel.org,emil@etsalapatis.com,ihor.solodrai@linux.dev,rongtao@cestc.cn,danieltimlee@gmail.com
Cc: ebpf@linuxfoundation.org,bastien.curutchet@bootlin.com,thomas.petazzoni@bootlin.com,bpf@vger.kernel.org,linux-kernel@vger.kernel.org,alexis.lothore@bootlin.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Thu, 17 Dec 2026 15:43:44 +0000 (UTC)

--===============1749706049805798404==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64

PiBzYW1wbGVzL2JwZjogZHJvcCB0aGUgdHJhY2V4NCBzYW1wbGUKClRMO0RSOiBDb21taXQgbWVz
c2FnZSBvbmx5OiBkcm9wcGluZyB0cmFjZXg0IHJlbW92ZXMgdGhlIGxhc3QgaW4tdHJlZSB1c2Vy
IG9mCkJQRl9LUkVUUFJPQkVfUkVBRF9SRVRfSVAsIHNvIHRoZSBjbGFpbSB0aGF0IHNlbGZ0ZXN0
cyBjb3ZlciBpdCBsb29rcyB3cm9uZzsKdGhlIGhhc2htYXAga2V5IGRlc2NyaXB0aW9uIGlzIGFs
c28gaW5hY2N1cmF0ZS4KCj4gc2FtcGxlcy9icGY6IGRyb3AgdGhlIHRyYWNleDQgc2FtcGxlCj4K
PiBUaGUgdHJhY2V4NCBzYW1wbGUgaG9va3MgYnBmIHByb2dyYW1zIG9uIGFsbG9jYXRpb24vZnJl
ZSBmdW5jdGlvbnMgYW5kCj4gY29sbGVjdCBzdGF0aXN0aWNzIGluIGEgaGFzaG1hcCBrZXllZCBi
eSB0aGUgY2FsbGluZyBmdW5jdGlvbiBJUC4gVGhlCj4gZGF0YSBpcyBjb2xsZWN0ZWQgcGVyaW9k
aWNhbGx5IGJ5IHRoZSB1c2Vyc3BhY2UgcGFydC4KPiBUaGUgYnBmIHNlbGZ0ZXN0cyBhbHJlYWR5
IGNvdmVyIHRoZSBicGYgZmVhdHVyZXMgdXNlZCBpbiB0aGlzIHNhbXBsZToKPiAtIGtwcm9iZS9r
cmV0cHJvYmUgcHJvZ3JhbXMgYXJlIHVzZWQgYXMgYSBiYXNlIGZvciBwbGVudHkgb2Ygc2VsZnRl
c3RzLAo+ICAgZWl0aGVyIGZvciBrcHJvYmVzIHRlc3Rpbmcgb3IgZm9yIG90aGVyIGZlYXR1cmVz
Cj4gLSBoYXNobWFwIG1hcHMgYXJlIHVzZWQgaW4gcGxlbnR5IG9mIHNlbGZ0ZXN0cwo+IERyb3Ag
dGhlIHNhbXBsZS4KPiBTaWduZWQtb2ZmLWJ5OiBBbGV4aXMgTG90aG9yw6kgKGVCUEYgRm91bmRh
dGlvbikgPGFsZXhpcy5sb3Rob3JlQGJvb3RsaW4uY29tPgoKVGhlIGNvbW1pdCBtZXNzYWdlIHNh
eXMgdGhlIHNlbGZ0ZXN0cyBhbHJlYWR5IGNvdmVyIHRoZSBicGYgZmVhdHVyZXMgdXNlZCBieQp0
aGUgc2FtcGxlLCBhbmQgbGlzdHMgb25seSBrcHJvYmUva3JldHByb2JlIHByb2dyYW1zIGFuZCBo
YXNoIG1hcHMuICBUaGUKcmVtb3ZlZCBicGZfcHJvZzIoKSBpbiBzYW1wbGVzL2JwZi90cmFjZXg0
LmJwZi5jIGFsc28gdXNlZCB0aGUgbGliYnBmIG1hY3JvCkJQRl9LUkVUUFJPQkVfUkVBRF9SRVRf
SVAoKToKCi0JLyogZ2V0IGlwIGFkZHJlc3Mgb2Yga21lbV9jYWNoZV9hbGxvY19ub2RlX25vcHJv
ZigpIGNhbGxlciAqLwotCUJQRl9LUkVUUFJPQkVfUkVBRF9SRVRfSVAoaXAsIGN0eCk7CgpCZWZv
cmUgdGhpcyBwYXRjaCwgdGhpcyB3YXMgdGhlIG9ubHkgaW4tdHJlZSB1c2VyIG9mIEJQRl9LUkVU
UFJPQkVfUkVBRF9SRVRfSVAKb3IgQlBGX0tQUk9CRV9SRUFEX1JFVF9JUC4gIEFmdGVyIGl0LCBh
bmQgYXQgdGhlIGVuZCBvZiB0aGlzIHNlcmllcywgdGhlIG9ubHkKbWF0Y2hlcyBhcmUgdGhlIGRl
ZmluaXRpb25zIGluIHRvb2xzL2xpYi9icGYvYnBmX3RyYWNpbmcuaC4KClNvIG5vdGhpbmcgaW4t
dHJlZSBleHBhbmRzIHRoZSBwZXItYXJjaGl0ZWN0dXJlIHZhcmlhbnRzIG9mIHRoZXNlIG1hY3Jv
cwoodGhlIGN0eC0+bGluayB2YXJpYW50IG9uIHBvd2VycGMsIFBUX1JFR1NfUkVUKGN0eCkgb24g
YXJtNjQvc3BhcmMsIGFuZCB0aGUKYnBmX3Byb2JlX3JlYWRfa2VybmVsKCkgd2l0aCBQVF9SRUdT
X0ZQKGN0eCkgdmFyaWFudCBlbHNld2hlcmUpLiAgRG9lc24ndAp0aGF0IGNvbnRyYWRpY3QgdGhl
IHN0YXRlbWVudCB0aGF0IHRoZSBzZWxmdGVzdHMgYWxyZWFkeSBjb3ZlciBldmVyeXRoaW5nIHRo
ZQpzYW1wbGUgdXNlZD8KClNob3VsZCB0aGUgY29tbWl0IG1lc3NhZ2UgbWVudGlvbiB0aGF0IEJQ
Rl9LUkVUUFJPQkVfUkVBRF9SRVRfSVAgbG9zZXMgaXRzCmxhc3QgaW4tdHJlZSB1c2VyLCBvciBz
aG91bGQgYSBzbWFsbCBzZWxmdGVzdCBjb3ZlciBpdCBiZWZvcmUgdGhlIHNhbXBsZSBpcwpkcm9w
cGVkPwoKQWxzbywgdGhlIG1lc3NhZ2Ugc2F5cyB0aGUgc3RhdGlzdGljcyBhcmUgY29sbGVjdGVk
ICJpbiBhIGhhc2htYXAga2V5ZWQgYnkKdGhlIGNhbGxpbmcgZnVuY3Rpb24gSVAiLiAgSW4gdGhl
IGNvZGUsIG15X21hcCBpcyBrZXllZCBieSB0aGUgb2JqZWN0CmFkZHJlc3MgKFBUX1JFR1NfUkMo
Y3R4KSBpbiB0aGUga3JldHByb2JlLCBQVF9SRUdTX1BBUk0yKGN0eCkgaW4gdGhlCmttZW1fY2Fj
aGVfZnJlZSBrcHJvYmUpLCBhbmQgdGhlIGNhbGxlciBJUCBpcyBzdG9yZWQgaW4gdGhlIHZhbHVl
CihzdHJ1Y3QgcGFpciB7IHU2NCB2YWw7IHU2NCBpcDsgfSkuICBDb3VsZCB0aGUgZGVzY3JpcHRp
b24gYmUgbWFkZSBtb3JlCnByZWNpc2U/CgoKLS0tCkFJIHJldmlld2VkIHlvdXIgcGF0Y2guIFBs
ZWFzZSBmaXggdGhlIGJ1ZyBvciBlbWFpbCByZXBseSB3aHkgaXQncyBub3QgYSBidWcuClNlZTog
aHR0cHM6Ly9naXRodWIuY29tL2tlcm5lbC1wYXRjaGVzL3ZtdGVzdC9ibG9iL21hc3Rlci9jaS9j
bGF1ZGUvUkVBRE1FLm1kCgpDSSBydW4gc3VtbWFyeTogaHR0cHM6Ly9naXRodWIuY29tL2tlcm5l
bC1wYXRjaGVzL2JwZi9hY3Rpb25zL3J1bnMvNTAwODk0MDY2NDk=

--===============1749706049805798404==--
