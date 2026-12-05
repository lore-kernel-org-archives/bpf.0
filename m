Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796506093;
	b=L2mDvTD/KKCTB/ElxbDzGiqz5IJlmoDp03QfNocAW7bYr8lVFZz/YFgGqKb0zS9SjCLb
	 DvDI7CyZmXZLNa9gn43D3iva8Q0IKCvLGPd+g+GpTXV4FzHVrpdct+q2eyuip4YXX84/z
	 d1nFge/fFIgcPjMw1Kyv3I2osWEqdTbWDWuoSaSU0rpJB8AZxuQFBPVqyIaP3VGoFRclA
	 TCREhFp/28KSS8hSC3OanAEZk5+ESz8R0mF23IZFOMaL4QOT7aQPD62yD1Kf5o0GXfYbJ
	 iQPIEeg62aHk411oKP2iDNMcpQifLB27LXPvm3DgSIbG0LPVrBkdwSCojBOqpBtZARQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796506093;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=gOHpcb4B87kP1dn77AzSYCWRHO4/4MtMLPXUK96QKJk=;
	b=BG012/2LNnA9xTUBtNiWQy8QVePgf/EdO+MqGernOv6S51snqgaMdC6n8S6eEljUQHwJ
	 pGHB8bJfHQyljfsjSf3yq4ygaslW0sFPk+O7HG7xvctBVVbJSDqk/6uxjlgsqjeIn264d
	 Mok0zZAN2VN8kGP+DD6Fy9C9hYytySwpz7s8DExIIqS55PH7naZ7+EwsN7YiPq7oWoqH0
	 xqivnDdWu+gCVt+37Sh1x6FW7p7lVMcPFHEzpO0ydiL+hE/F2FgeLrny3Nyu1Vdfo0its
	 bsbZXQV20jUqSKvWnPTW9vQgB7uLMujlzM0nCtRw8mHHyLxzhqbQTrAyIqzMxvQfbow==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hp3wCoaT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45A76606A31F;
	Sat,  5 Dec 2026 21:28:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hp3wCoaT
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796506093;
	b=l+ZjEIA/F4jRqbIrgwU5/sblOdSXSTPVQHUU0Ldzbs1oVRWB1mo87wYGQC/jzNmZ+L1o
	 xYRJYnrrji/hcUws4iL2Shgpl/OLadg1SMJ9NOYcZ41ajMX3RRyRIg3exBFZa21aZ31q+
	 +TQBHINniWPNNeaapBlGCN3K6RreEFB0aXS3NmzV6HFx5xZEwcmM3kd2Tt+K6mXZhDk3R
	 ySJmo/sZ3pMwtFMZpAvqj3Gp2ZzzHdlYK44rr6E885BXv0CDdF2abpfQH9Cq0YPNMCBPF
	 J/ivxJ7XXua42S4QHERQIWBsDlroCLt2g3BneAgm/xkjUzw8dJv7G3pLPEEO2A83uOQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796506093;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=gOHpcb4B87kP1dn77AzSYCWRHO4/4MtMLPXUK96QKJk=;
	b=W8smoyZ/pQkNw8zkcMYIk/aPaPTZbS4/LlB2VBHcSZ4214sdu9L3eoni7zFccvawGSwM
	 v5r9FxE8co0dDSuKkokN4srN71BLb0VGdJQhTxphkzR0Mk/yDvaqieZbZAtXhnhzJpDQV
	 TTfhDER2y0MigeRuK7gW4DJqe6etKtowa/8iAtRA/d65dW/HOYv5PN1AwYw/7ZmWhD3Hc
	 P0ou2lT6PIo1gvYQ+amleXebjRwH1knlL8GWZapu4cKGU3t/zfe6Amhi/ctrDa3uppPnO
	 3cRRVyOy16vSpwblptFL+zHVHcYB2duS+Ncfp9ygmBQqZWBLw9KxnzRTEkgzyTNI8cw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9A1141F00A11;
	Sat,  5 Dec 2026 21:28:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796506093;
	bh=gOHpcb4B87kP1dn77AzSYCWRHO4/4MtMLPXUK96QKJk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Hp3wCoaTyMHsEf0qgJcrX2PhqmITMc842e/WB3usb/EqW+pCd5phNX41IZum6bAf/
	 FRwdBBnsI/3wXKxHFEVf1dGfNf2qaZzr7BNp6gG7oR3GhXBqpPCKHge3l58Z1JFT5T
	 HNOqlxEgV3joHSbes01pffUOA/vN88V1VWbf7aCM0X9jTWyvsLbZnmE/YheE9gdmrN
	 TnUOyNbCAT72MuIFtVIDc+XMiL0iFrUwnf7Y8ooNdtYDqbz0GfzznQfC5ABckyn18s
	 TpbPl2FRfYwKOJ/3xdSaHWPN98LtBgFQ5sPpmYWtrx/2hEA/Dgl37w84Yk7CUdxhHr
	 qvjbb1XCFPDVQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 266B05048F;
	Sat,  5 Dec 2026 21:28:12 +0000 (UTC)
From: =?utf-8?q?Geyslan_Greg=C3=B3rio_via_B4_Relay?= <devnull+gg.condado.dev@kernel.org>
Date: Sat, 05 Dec 2026 18:28:09 -0300
Subject: [PATCH bpf-next 1/3] libbpf: Do not resolve typed ksyms through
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
Message-Id: <20261205-libbpf-weak-typed-ksyms-no-vmlinux-btf-v1-1-77cc642f7d4b@condado.dev>
References: <20261205-libbpf-weak-typed-ksyms-no-vmlinux-btf-v1-0-77cc642f7d4b@condado.dev>
In-Reply-To: <20261205-libbpf-weak-typed-ksyms-no-vmlinux-btf-v1-0-77cc642f7d4b@condado.dev>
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
 linux-kernel@vger.kernel.org, 
 =?utf-8?q?Geyslan_Greg=C3=B3rio?= <gg@condado.dev>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796506091; l=2080;
 i=gg@condado.dev; s=20261205; h=from:subject:message-id;
 bh=tTDO1Ks/LOphCAkEEuMv3O19rsyLIL6DG4BMGXt746A=;
 b=lL7YRo0cU+bW+P6Z94/Xco46sI02m+CjdUoy+LsYUzVqCSyNZRJQLaFzU8GCa5kZTPINQ4e7V
 70zHldLdvdBACxKnTXNILr/fna9PhQeNx33/OLFJBYMXyPYai18Gbhc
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

A weak typed variable that kernel BTF does not have is left unresolved
by bpf_object__resolve_ksym_var_btf_id(). If kallsyms has a symbol of
that name, the extern is set all the same, and it is relocated as
BPF_PSEUDO_BTF_ID with id 0. The verifier rejects the program:

  pseudo btf_id 0 in ldimm64 isn't KIND_VAR or KIND_FUNC

For example, on a kernel whose BTF describes per-CPU variables only:

  extern const struct file_operations bpf_link_fops __ksym __weak;
  extern const void bpf_prog_active __ksym;

Have kallsyms_cb() skip typed ksyms. A function ksym always has a type,
so this replaces the check that skipped functions. A weak typed
variable missing from kernel BTF now reads as absent, as it already
does in an object with no typeless ksym.

Fixes: 2211c825e7b6 ("libbpf: Support weak typed ksyms.")
Signed-off-by: Geyslan Gregório <gg@condado.dev>
---
 tools/lib/bpf/libbpf.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/tools/lib/bpf/libbpf.c b/tools/lib/bpf/libbpf.c
index 2b188e64e356..6fe0143ea959 100644
--- a/tools/lib/bpf/libbpf.c
+++ b/tools/lib/bpf/libbpf.c
@@ -9769,7 +9769,6 @@ static int kallsyms_cb(unsigned long long sym_addr, char sym_type,
 		       const char *sym_name, void *ctx)
 {
 	struct bpf_object *obj = ctx;
-	const struct btf_type *t;
 	struct extern_desc *ext;
 	const char *res;
 
@@ -9781,8 +9780,10 @@ static int kallsyms_cb(unsigned long long sym_addr, char sym_type,
 	if (!ext || ext->type != EXT_KSYM)
 		return 0;
 
-	t = btf__type_by_id(obj->btf, ext->btf_id);
-	if (!btf_is_var(t))
+	/* Typed ksyms, variables and functions, are resolved through kernel
+	 * BTF only.
+	 */
+	if (ext->ksym.type_id)
 		return 0;
 
 	if (ext->is_set && ext->ksym.addr != sym_addr) {

-- 
2.56.1


