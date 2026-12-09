Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796819044;
	b=1kkaD+xMfEurn0NM0lH6Fd3+R5Gt5NUJQZrSxrbVSnWfV/bkKCFs7+QxiHJZqZQsIs4W
	 ohdvRjbTYCQOPh4Lk0MOICsSDGLkl5jSSHMbcFXSJd86B6RC86P2BK/0SLVWwYM37Iwch
	 8A36R3Y+9Iq31ynfLd4HK46M2hiElhiseEkLLV4p359dEiFYOJ28ZoGIieg8IzOh3LDaN
	 06yJvqbFOcVzdEqXBddOklBsmYdy4XCsqFWYu1f2nTtgzXu5NAjS+wNYbZ0mUIrlYly5c
	 ye3U6mwi4LujEmk2JSR0MpibEOreL1czClflo0Ha/l/EHr79sale8o7IL/+++RqBpKA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796819044;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=6410Kzh8ryz5+6zAuWaASjsMfJCnqF9u1dxanb10YG8=;
	b=e0P9OjD/CRbikv4Wev7vds0gUHmKl7OMAdO3t5SQ4k2tAiehaWzlZMDEQwwmQ2TzoURi
	 2dif/+oMR8jgqaOnmCvlstda77+6IU0lwgNJXBWQDnReb5iZddk/5zwVy+/rIJiK9bbzW
	 gYCWazYe9F4BP2xghRzyqvv305MeZnJjanBzmv35N8A/0kXke35oek7do8nNCvrUvUeZB
	 6BvaS8Qwf6C1kcr5AwXnjnKy2LBHQ2XmwbApGXeuYgna5rScswov1LaNFhsuuYAiHTarh
	 5nAEY+OuTEJDJWcNkX15oihkeSriJg15P0pY8y39kvRyvxmANYwq5KMSj3KfwYEY/tw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FG3JYMuW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C59E3606A334;
	Wed,  9 Dec 2026 12:24:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FG3JYMuW
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796819044;
	b=rwdsWxpEmRtT9vW9Dns4XoHbdzD0X8ua6Xtunw9EaNeGrm1hb8Ako2i8ABx1+16uji5f
	 DHRta5yhxWNTJjILnghJQ7wDi12l7z2TDARYpHQkIHM5rcNHSornfhuDLDaI2lIkt5A77
	 m1ydhZ4FeoMoxqNhauD3Oab39dOHhV+7CigbX/QIf3N77QSfteomTRj+lVLVuP8yi+h3s
	 w6Q9iy6X8AFq/wcEvaySdSFTJ7GgUMxM0owVKmV9ARRYFjqavVKjZSbChe9io1Pp6LYTj
	 RsRtWWKwflhDfLz2Tb7YSEAEOFdLw6P4vgI+oFWd3PyivZnIzusSWOletFG2JESWgIQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796819044;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=6410Kzh8ryz5+6zAuWaASjsMfJCnqF9u1dxanb10YG8=;
	b=sLK/fzxqZVq/U3ncLbbZ3I/j5hJBWdXnNuKgKrF5W7S1eJ0dcMM05bhIJzciSGN79pnD
	 s3+CaO6qmRrWj4QIQUS4X3eC/JVY0ZXT+aKm7xTiPJTlUGBSSSVSpqG2I6D2yDM1IAHjW
	 bDzdWNOXTG+0Ux60WBwMwpRHV61/cHlrTpcn9z4gEpoBwAkAU3cEk5W7DNqK6rY4yq2ww
	 KnNxTVkk7m37t11ZZJbEZhbKwNaN3ATF3amth4gmyqIDMyl5tBoKeCO6ljNGJFXn2yYLx
	 USLDOC6jVmAshyNAzHsIS6CBOQCSDmZOqkVuT/JCUcOm7i170+dluc3QgUj/PzmnF7g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id CC36E1F00A04;
	Wed,  9 Dec 2026 12:24:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796819044;
	bh=6410Kzh8ryz5+6zAuWaASjsMfJCnqF9u1dxanb10YG8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=FG3JYMuW+dsgHz57GQIvHU/z9qU5bN+KdQ1pIeWiTG48nQCuskOQFNZS5RdGim6uN
	 SlHvXrhxLRYZRDTgigi9MJ3ujaQIQbWDQa5dbRZKLG/NA33KyAgpIDZDGFpsfGio7t
	 MIB8UGqsMsdWBNUjBM3zcK9MHRfZ6i/9sBAAjq3ySbF/qImw4HqZEC0ban5YWKrUP6
	 x9PMs62lQCoiP5i/hsWYKqwLlw7e8M3dP7LlsXzTeXuk5ZOlwmFGTV8AWgL8Hz3hEc
	 QWSxmgjMDhdEZ0sWOtVTCpzDXoposNpLgDTUeyvZ+VAPzRD3Ivwj9PPkReLOqBzxhh
	 +Yvkyx8MbdTWg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5DF44518F8;
	Wed,  9 Dec 2026 12:24:03 +0000 (UTC)
From: =?utf-8?q?Geyslan_Greg=C3=B3rio_via_B4_Relay?= <devnull+gg.condado.dev@kernel.org>
Date: Wed, 09 Dec 2026 09:24:02 -0300
Subject: [PATCH bpf-next v3 2/3] libbpf: Load objects with weak typed ksyms
 on kernels without BTF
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
Message-Id: <20261209-libbpf-weak-typed-ksyms-no-vmlinux-btf-v3-2-a2edc9dd0560@condado.dev>
References: <20261209-libbpf-weak-typed-ksyms-no-vmlinux-btf-v3-0-a2edc9dd0560@condado.dev>
In-Reply-To: <20261209-libbpf-weak-typed-ksyms-no-vmlinux-btf-v3-0-a2edc9dd0560@condado.dev>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796819042; l=2992;
 i=gg@condado.dev; s=20261205; h=from:subject:message-id;
 bh=woiLb9DeU2qylAos41qCbUrn/MQxMAja+hwDamlvB6Y=;
 b=49FblHHAcJrHST9geeHINX6n6cxEOew/FXOEpaH/sJBMHQCvp/6NwcOcyG+jbyjw/ryaPAA36
 qHvRDhBFr7uD96KgW/PBTwG1v1n15IaT3fkUSxsm1cNs0a5oFcrUZHh
X-Developer-Key: i=gg@condado.dev; a=ed25519;
 pk=iqdtnNU73f31AFToNb/1HhaWgNZlFWKaIzcm7iTVwI4=
X-Endpoint-Received: by B4 Relay for gg@condado.dev/20261205 with
 auth_id=1757
X-Original-From: =?utf-8?q?Geyslan_Greg=C3=B3rio?= <gg@condado.dev>
Reply-To: gg@condado.dev
Content-Transfer-Encoding: 8bit

From: Geyslan Gregório <gg@condado.dev>

An object that declares a typed ksym makes libbpf load vmlinux BTF, and
bpf_object__load() fails when the kernel was built without
CONFIG_DEBUG_INFO_BTF:

  libbpf: failed to find valid kernel BTF
  libbpf: Error loading vmlinux BTF: -ESRCH

It fails even when every typed ksym is weak and btf_custom_path serves
the CO-RE relocations. Weak ksyms are optional: when one is missing
from kernel BTF, libbpf leaves it unresolved, its address is 0, and a
call to an unresolved kfunc is poisoned and must be dead code. A kernel
without BTF has no kfunc and no typed variable to resolve to, so it is
the same case.

Stop counting typed ksyms in obj_needs_vmlinux_btf(). Have
bpf_object__resolve_externs() load vmlinux BTF before it resolves the
typed ksyms, and leave them unresolved when there is none (-ESRCH). Its
last loop already rejects an unresolved strong ksym, so an object with
one fails as before. Any other error loading kernel BTF stays fatal and
reaches bpf_object__load() unchanged.

-ESRCH is also what a process gets when the kernel has BTF but it
cannot see /sys/kernel/btf, in a container without sysfs for example.
Its weak kfuncs then read as absent although the kernel has them, so
the "Error loading vmlinux BTF" warning stays.

Suggested-by: Alexei Starovoitov <ast@kernel.org>
Signed-off-by: Geyslan Gregório <gg@condado.dev>
---
 tools/lib/bpf/libbpf.c | 20 ++++++++------------
 1 file changed, 8 insertions(+), 12 deletions(-)

diff --git a/tools/lib/bpf/libbpf.c b/tools/lib/bpf/libbpf.c
index e3e17bbfa960..b74573bca034 100644
--- a/tools/lib/bpf/libbpf.c
+++ b/tools/lib/bpf/libbpf.c
@@ -3740,7 +3740,6 @@ static bool obj_needs_vmlinux_btf(const struct bpf_object *obj)
 {
 	struct bpf_program *prog;
 	struct bpf_map *map;
-	int i;
 
 	/* CO-RE relocations need kernel BTF, only when btf_custom_path
 	 * is not specified
@@ -3748,15 +3747,6 @@ static bool obj_needs_vmlinux_btf(const struct bpf_object *obj)
 	if (obj->btf_ext && obj->btf_ext->core_relo_info.len && !obj->btf_custom_path)
 		return true;
 
-	/* Support for typed ksyms needs kernel BTF */
-	for (i = 0; i < obj->nr_extern; i++) {
-		const struct extern_desc *ext;
-
-		ext = &obj->externs[i];
-		if (ext->type == EXT_KSYM && ext->ksym.type_id)
-			return true;
-	}
-
 	bpf_object__for_each_program(prog, obj) {
 		if (prog->load_strategy == BPF_PROG_LOAD_STRATEGY_DISABLED)
 			continue;
@@ -10080,8 +10070,14 @@ static int bpf_object__resolve_externs(struct bpf_object *obj,
 			return -EINVAL;
 	}
 	if (need_vmlinux_btf) {
-		err = bpf_object__resolve_ksyms_btf_id(obj);
-		if (err)
+		/*
+		 * No kernel BTF: typed ksyms stay unresolved, the loop below
+		 * rejects strong ones.
+		 */
+		err = bpf_object__load_vmlinux_btf(obj, true);
+		if (err && err != -ESRCH)
+			return err;
+		if (!err && bpf_object__resolve_ksyms_btf_id(obj))
 			return -EINVAL;
 	}
 	for (i = 0; i < obj->nr_extern; i++) {

-- 
2.56.1


