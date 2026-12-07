Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796644885;
	b=0b76KEbZiY4XCo636O+RJwFU8dzyGZ6fkjxuSaFNeNeILBkWgRhnTsbH0h/YDKKLIIDx
	 6T6z4FYW3HWdKtezMEXdhMZ4HrM7vG0SfN6cYC918lWGCkSa2bEVC0butiOQ33a1iprZc
	 mCUDxKhH/0WNnm9DSC8+6ZFrZMkBd7ra7BEtyi0KApXQpq6yRpFvttNsvK8/+unojXhf/
	 i4T/3ylFmrQ7Z8/t7n6SVfoexZNqN2DJ6MTmxR1Z3MkbHjw9ld886RwYlQ/oLsVZt1kFb
	 omIaPeD2C+Cx78nWE/voU8opu8Z6xuzJD6EszF7CvTu46zHg/gPeec/BN22va3RYi9Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796644885;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ZTj0EJwCbRxO/2TAcYsf/iQD7490PEa3+PHa+sddXFU=;
	b=FYf5vAZny5f5WNy3eZ1LH4UHguf54Mab6JlnD5pqXdclhN2Lu7vRSAOubLJNlAYt1q56
	 BxKoSf/vcg8Y0xKNaEdHh8PPkqAdwwd8X3qtp/laTJu1b6MpnGIOfgke+WVDStX43KTRB
	 0jry4pKENqqkiS4CKK2uygXyTgrSCJQLwCXw9vVXml74mpDQj0LhY+dP+SoSWtjw/3JPY
	 1X7no9cHt5qsLACjrT7pJ8irXPgssq5M+xTsKiQ21XdryKpk2cUd63f3Up6eCzxxF/bE7
	 4hGwTQjcZjmz2lwMrPUNTgRWOSUbThQMPS39shVo3NdKE0BQU09froqtAFW315RYPcA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QFEg2bhO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 353C4606A326;
	Mon,  7 Dec 2026 12:01:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QFEg2bhO
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796644884;
	b=uV/rApRll5G7Zb1fkak9lah9pN9vqxiELBvWbzotFqdyu3ZiDVpA/qSE2oEVfTANviAt
	 yVdMUosZ/b+th0Q0E5/wToqZ5UBzKf+ECbXeiawMVtLSqQggAsJVk2qXtm8uZ3gPcb4aQ
	 DNuYrklo3ZDuaSFd2tlzxyHiTbZlxK6A1OC2FMHLuHE8a6tNAH85Vf9ZiP/xBLQzqOmp/
	 l5UOqncjtoE0xp4ZPsyyGEca/60/a5N678Q0dYApOVKse8PE2YQW47ULV9bO7tpPZKQJw
	 JUwM2/Zmg8Eiob2chdO7wEt9ZkwzbeRta9XycoyfuE06ScHp8+aYsG7mCSurfaJKlOg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796644884;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ZTj0EJwCbRxO/2TAcYsf/iQD7490PEa3+PHa+sddXFU=;
	b=ifaZKdyO8p4UVuKQs8/67x8cCVAc1sU7xUTbagglZeIDMi/gCvJwaoeP8rzaDASyz1vl
	 o8WddkvgO+Y3P2L+VBn6kSpRtg+Rx1zhreWnscDg/1P9BVDDMETVL9XKHgZUFnVToOFtf
	 CN5lEiTcpuNyUgo8guxakunG9qVBRHpriHDHGrmdetYL/V4Ag5ynWYva8i5DxxboHI/Qc
	 6+ZMmDZOjoJlQ5fIkta5idit/rCiU49IN5UCZmwK4U4Ljt6v5PK3lgweouT5uBeUAvaHH
	 /ED3lNwxY9lrbjsUN6V0SEkK0zf1LvVuPI88Ci105nGCMkW4PRRpTj33bK1Oj3L0m5g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4199D1F00A07;
	Mon,  7 Dec 2026 12:01:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796644884;
	bh=ZTj0EJwCbRxO/2TAcYsf/iQD7490PEa3+PHa+sddXFU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=QFEg2bhO5JMxfqro+tRwnrVmne6RVG9K+UJ2wqn2Vvy2XVvmdSW6tM8/O8ZtgOL5z
	 0F8+a+7dg1J4gWABtMM1IYf6OUSeiANgFhfdq+dHAucr5+8SPwHhlN6Ro+T304pdLt
	 Whd70C1/DgqT1A5lyoMOjtQoTSvyG3amCrpQ9BJyowH0/Og9MSFrJ0PchuZO+9owTb
	 xU4rlWu4RtgNx4QEvuydubObkVn34b2hPD9AvElPxYg2sAA48LPP9+QiBWUzMWvIdF
	 ToYDvR1SqJrNn3ir+Gn5bc6DKf1bgxXX9x31yXgP44N5a7NArKmeNiSx048ApSD8+0
	 DxzxtQu0vPR1w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C336F50C8D;
	Mon,  7 Dec 2026 12:01:23 +0000 (UTC)
From: =?utf-8?q?Geyslan_Greg=C3=B3rio_via_B4_Relay?= <devnull+gg.condado.dev@kernel.org>
Date: Mon, 07 Dec 2026 09:01:16 -0300
Subject: [PATCH bpf-next v2 1/3] libbpf: Do not resolve typed ksyms through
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
Message-Id: <20261207-libbpf-weak-typed-ksyms-no-vmlinux-btf-v2-1-92ae7ea3ed1a@condado.dev>
References: <20261207-libbpf-weak-typed-ksyms-no-vmlinux-btf-v2-0-92ae7ea3ed1a@condado.dev>
In-Reply-To: <20261207-libbpf-weak-typed-ksyms-no-vmlinux-btf-v2-0-92ae7ea3ed1a@condado.dev>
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
 linux-kernel@vger.kernel.org, tweek@google.com, 
 =?utf-8?q?Geyslan_Greg=C3=B3rio?= <gg@condado.dev>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796644882; l=2087;
 i=gg@condado.dev; s=20261205; h=from:subject:message-id;
 bh=MnoHSRdcLPkivxZpKM+JhQ0mzczir/e5aISgCySoom4=;
 b=492/EQwnTlC+X/yrJgAI4t8LKjYGz8dF4BNNq0dicXd6l04sWqCF0rJK8s+7TsgpqOkSbwe6A
 jlhFNpQks2JBKH7BDpBQZDVYa2MQx5qZyhQuAyStBYmLcm5WgLncK7j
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
 tools/lib/bpf/libbpf.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/tools/lib/bpf/libbpf.c b/tools/lib/bpf/libbpf.c
index 2b188e64e356..e3e17bbfa960 100644
--- a/tools/lib/bpf/libbpf.c
+++ b/tools/lib/bpf/libbpf.c
@@ -9769,7 +9769,6 @@ static int kallsyms_cb(unsigned long long sym_addr, char sym_type,
 		       const char *sym_name, void *ctx)
 {
 	struct bpf_object *obj = ctx;
-	const struct btf_type *t;
 	struct extern_desc *ext;
 	const char *res;
 
@@ -9781,8 +9780,11 @@ static int kallsyms_cb(unsigned long long sym_addr, char sym_type,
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


