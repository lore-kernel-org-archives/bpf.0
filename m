Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797859743;
	b=QYqD3YFmAQFrP67tk2OM0J2rk5yjzysSX2VfdXNs1OO5BTZfRN0A6nyvoN/UQsjaQz0g
	 UUliy+fKEEDOzv0swVRys+wOiCSUpHJzvTvb9DF5U0KzBH8kVmpdICUMdVCYZENjQ/aYg
	 sQ2e9jYUckZUcUX2+vKKLpQrs5caxMz/mY7zapL5gNuANpbTFx58YCiLOVFD6rJFlnDI+
	 5S0iJXZcqmXtfr4fJomeNxPXOAHj3JK7ShZG1cPvuHWPty9nK4nNJSf3RyNg+wIY+aZ0B
	 DuQKAFXRmSTkSmsO6po1zDRNlJ4D3PaQUE7a56gIfeEKxnu3Ca8eCoTBJBiGQ0QM40A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797859743;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ZBEP7zPH24fqtropB0m0B7w3bN19Tgof8jNp918mUPI=;
	b=1Gec8CuYAG1RczLMm/UHVFxbgMG2hN7KZu2MYn8S9umQZF3ZwmVtBS93/47icUCY08sZ
	 fRNFwPVutijhyYcwFYaTBDWFWg9RtKH3p6WwSWemnIn1E+A/jpE8vy8m7+66XaN4OhCgC
	 JepuGSU+kzmCTQ79ndG8akcbhbSgBgTgYuj8fCQT381sPhztnohSow2BpEWu2Shp+nNtO
	 4Ef1rw2e/XNlDBM1SR+LfWMOQdozTnIeNaovQMDMh1qmE0Kn+VQz7qQzy6kkJJGZoxWa3
	 DI2fRRnRp/rFOqJ252L/1nzf4nOd8NpfWdsxPNIaJp1wXP1QJPqQxNuADXLLJOFQcfQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xy9YAztL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 122DC606A33A;
	Mon, 21 Dec 2026 13:29:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xy9YAztL
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797859742;
	b=MMFdxfcxZgupUI7VSI8Edp5GjwlVU/ej1NjJrP/i+gHKNNtV+R8QR3ebJvyjrcZx3j7Y
	 3XqmNM+euLaJ5FCfB6Utc+KGfl78hQME/8yardic1g8dft1zTa2bVReuQ36YvWjhM8ZdP
	 eHt6BT4aIjlGXQEUpwJjWOVb+2TkVFICN40Uf75RJ/p89nfhONV2jMMU3Zk05YRZc9om3
	 +Y7Yv+CalB4RY9RCqw2I333UB7UcmIs8jL10reZi8zhGZx8U92glfMG8hO31C3BY+naOG
	 zSNukSVVZnEscet7l4W74TZKkNpKm6WAP+86nw7o46+fsqeDD7uitMaPpqzSbmN2pwg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797859742;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ZBEP7zPH24fqtropB0m0B7w3bN19Tgof8jNp918mUPI=;
	b=ZTnhwLTltWIpIJW1EIyTygUGsI73C0tTn3C7OSnjtmkMfbYI5dESEDBKySdECGthDzVQ
	 Bw4EOppdOqzpXlkaKRVxPKJoMzsyq1XzYYS3lRS/ltv3hfSVJ/w1uyjj0iQ0jcmDpkB4U
	 dJRCIvSc4KzmYIRR5+ynh2xTe7MDS1W6Fs4VZ0GsnHL1qOKazt9qJ8blAlmP6aUzKTPjg
	 6vIEGD6m8ugugHUBNhAG/zaiux4oe8DjvB9CJQLDIfAU5kHa47g/3BsVQ6CJw6UwLeI4j
	 kgne3ObPek0GqxTRmZbLC7Nks2HsrhSsNnYYLY1yuAi3sj5Awnsrdm3cyUnrFVAGVIw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2FEF21F000DA;
	Mon, 21 Dec 2026 13:29:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797859742;
	bh=ZBEP7zPH24fqtropB0m0B7w3bN19Tgof8jNp918mUPI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Xy9YAztLTo6UkS+O58bXGiKGZmpXWRchyeNxdISDHhI8jxtaYnKxZur6brfF0QG8/
	 hxBUpKvHSuG2JuXrJTEAooZak7kH4ptJYC+BAMIf6koXU1UEbGYy5D8Y9jAYvAdRQ2
	 e/tAId5sgnAWOD5OzGtTLd53CLVynDbo2+kynbEiOm9pF8ZO+0WOty/QR/wjEVun3H
	 z6Vhrt0zzmDiuv9cQFIoHT7YTx0puwYTTnmJaRrOqMifMig5+B8X4GLhXtU2EegDU+
	 eRAhAsi/sjtWV3bWcXNznHE++waBaDGnca19D6hEzF9XMnSpbC57IHoRQtQUVK0biB
	 UpLE7Aj95wvrQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B4B4D562AE;
	Mon, 21 Dec 2026 13:29:01 +0000 (UTC)
From: =?utf-8?q?Geyslan_Greg=C3=B3rio_via_B4_Relay?= <devnull+gg.condado.dev@kernel.org>
Date: Mon, 21 Dec 2026 10:29:01 -0300
Subject: [PATCH bpf-next 1/2] libbpf: Do not resolve typed ksyms through
 kallsyms
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261221-libbpf-typed-ksyms-kallsyms-v1-1-4bbeb7f63aa4@condado.dev>
References: <20261221-libbpf-typed-ksyms-kallsyms-v1-0-4bbeb7f63aa4@condado.dev>
In-Reply-To: <20261221-libbpf-typed-ksyms-kallsyms-v1-0-4bbeb7f63aa4@condado.dev>
To: bpf@vger.kernel.org
Cc: Andrii Nakryiko <andrii@kernel.org>, 
 Eduard Zingerman <eddyz87@gmail.com>, 
 Ihor Solodrai <ihor.solodrai@linux.dev>, 
 Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
 Kumar Kartikeya Dwivedi <memxor@gmail.com>, 
 Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
 Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
 Emil Tsalapatis <emil@etsalapatis.com>, Samuel Wu <wusamuel@google.com>, 
 Shuah Khan <shuah@kernel.org>, linux-kselftest@vger.kernel.org, 
 linux-kernel@vger.kernel.org, tweek@google.com, Hao Luo <haoluo@google.com>, 
 =?utf-8?q?Geyslan_Greg=C3=B3rio?= <gg@condado.dev>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797859740; l=2115;
 i=gg@condado.dev; s=20261205; h=from:subject:message-id;
 bh=4fDGAv6uAye2vduRa3qQni+KnU5QC3M45mUFNgQhxBE=;
 b=yi5CwSKrH5XoEOo0BRcrm4jByH13agw/yBNYPnKdEnP/gaP3Jpokse9RXy7S9bxrRm+aPDCwM
 eh0Zc9K+IH4D5iqPAy7VB1P+Yp5OGmf0088QNL3IJ4fdj8uvX4TUFs0
X-Developer-Key: i=gg@condado.dev; a=ed25519;
 pk=iqdtnNU73f31AFToNb/1HhaWgNZlFWKaIzcm7iTVwI4=
X-Endpoint-Received: by B4 Relay for gg@condado.dev/20261205 with
 auth_id=1757
X-Original-From: =?utf-8?q?Geyslan_Greg=C3=B3rio?= <gg@condado.dev>
Reply-To: gg@condado.dev
Content-Transfer-Encoding: 8bit

From: Geyslan Gregório <gg@condado.dev>

libbpf reads /proc/kallsyms when an object has a typeless ksym, and
kallsyms_cb() marks every variable ksym it finds there as set, typed
ones too. Typed ksyms are resolved through kernel BTF, and the
relocation of a typed ksym that is set uses its BTF id only.

Kernel BTF describes only per-CPU variables: scripts/Makefile.btf does
not ask pahole for global_var. A weak typed ksym of any other variable
is left unresolved by bpf_object__resolve_ksym_var_btf_id(). If
kallsyms has a symbol of that name, the extern is set all the same, and
it is relocated as BPF_PSEUDO_BTF_ID with id 0. The verifier rejects
the program:

  pseudo btf_id 0 in ldimm64 isn't KIND_VAR or KIND_FUNC

For example:

  extern const struct task_struct init_task __ksym __weak;
  extern const void bpf_prog_active __ksym;

Have kallsyms_cb() skip typed ksyms. A function ksym always has a type,
so this replaces the check that skipped functions. A weak typed
variable missing from kernel BTF now reads as absent, as it already
does in an object with no typeless ksym.

Fixes: 2211c825e7b6 ("libbpf: Support weak typed ksyms.")
Signed-off-by: Geyslan Gregório <gg@condado.dev>
---
 tools/lib/bpf/libbpf.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/tools/lib/bpf/libbpf.c b/tools/lib/bpf/libbpf.c
index 1efdd4bf1a9a..c5500656280b 100644
--- a/tools/lib/bpf/libbpf.c
+++ b/tools/lib/bpf/libbpf.c
@@ -9804,7 +9804,6 @@ static int kallsyms_cb(unsigned long long sym_addr, char sym_type,
 		       const char *sym_name, void *ctx)
 {
 	struct bpf_object *obj = ctx;
-	const struct btf_type *t;
 	struct extern_desc *ext;
 	const char *res;
 
@@ -9816,8 +9815,11 @@ static int kallsyms_cb(unsigned long long sym_addr, char sym_type,
 	if (!ext || ext->type != EXT_KSYM)
 		return 0;
 
-	t = btf__type_by_id(obj->btf, ext->btf_id);
-	if (!btf_is_var(t))
+	/*
+	 * Typed ksyms, variables and functions, are resolved through kernel
+	 * BTF only.
+	 */
+	if (ext->ksym.type_id)
 		return 0;
 
 	if (ext->is_set && ext->ksym.addr != sym_addr) {

-- 
2.56.1


