Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796621167;
	b=I+UNWP1MI9kA79B5yk0OPCusMR2ikNFWh+d+xwJ7jM3NaD4XlibJRKP2in7SzBh0nYyM
	 mC0OK1bZ/kASG+w427E2FJ99tQHcBIiFoI/tW/doxIS4CMvp7zD63DKTfvz7afWlKC1QJ
	 as428fes7qrtDJld0vMDgrCAypsaXZ+Bpc074GtNDl3Caxe1Wx6DaugY4K2hGmDigXoWA
	 1irQ2/APyCs1JxoHv/bo6Qeu+ru9hriAVjZ28aNM90A3PIUvu6aimqvRc+cXoATNY+gZI
	 D+qp7gZGphcl8CFdQ8w7ZKNt7r+cxtZLDQr8zNXnc6krSOj9muIix4uSuhaQFZovzjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796621167;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=dJQJhtp64KB4u0AtKoyFDNwzB5rvWHGT3+EYp374nNg=;
	b=vJllItOxkhVsld+MXdO9jfJ2CWSCTjKSKGY/hR+KZyWPO+yOAGq3+sWptlTCJw5iSRnv
	 tIlqpSM75HNkJzHlFSSd7ZCaTpQBaH3IY/V9VssG/PsUg+UKaI2FfKuJygEWnRDtwadPg
	 6FXZyRliX0H3PW/WBKE2xvWuaOItfHnkFqne87cK4rro0GL1UhSR2Ju4+3sUzXYVQXSv4
	 mrozn0gpXL5Z/bH17moIX9I4sx8tZ/PJLp7MaVBZrKbNa2ZrrpdQ90K7PJyNixHG8v1LZ
	 llCkGrTrl/hB9anDYFumDnvIerkELOqVVH+WLs2V02/DcY1Ma/tzXsGyDw+gv3Y3Hsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MD0US5Ip;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18A1A606A31F
	for <bpf@vger.kernel.org>; Mon,  7 Dec 2026 05:26:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18A1A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MD0US5Ip
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f037bc348dso21634145ad.0
        for <bpf@vger.kernel.org>; Sun, 06 Dec 2026 21:26:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796621166; x=1797225966; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dJQJhtp64KB4u0AtKoyFDNwzB5rvWHGT3+EYp374nNg=;
        b=MD0US5Ip95RRUmzp3ZU4EBun27yawGez+p6Pcu+eGu3tWwGNEH4oD9KNDLBiQgZJ4o
         Gw/3G3q8+Y41hZFWS7vhy4cHAbV844XlO0NXlOAG7/Xh7yGqo55AemB+ywGt2P8kJn+o
         c+2KHsx0Mp6CLyxWVCfAb1rXgiGRJlT3hx5egNmRE/ZI4vjiAt6qx3ZhzzT/EGMOagmU
         m0UdjDVf6tYE9foTTfUGlfRYA5V1ojtSr2FufALAffnSaaaIr26KEe4+xlsEhirnoDWm
         t4Wy8vq7s6gK3k4ozqFpkqjWMuTYwyutyIWKkVy5aBJnredA2c2Tq3zridNI6ptdNakW
         u3WA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796621166; x=1797225966;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dJQJhtp64KB4u0AtKoyFDNwzB5rvWHGT3+EYp374nNg=;
        b=KrpoBuqLAv9mc+Igg8o0Z9UWhuaQIvdHI9VTLJjgmMP/WIIyJWg2Q/1TdHEObF+6zm
         TpWuqqc94fgO7UjScvLApQIjS6eaDBxhdb8eJvGp+VJoWFTsvUHpsR4eLTyZ0fe1Sz0h
         B+0Jy3aAy8BuB8+AeRRyuLcOxANoP1DNzu7C0SOm/3Kx5dk0p3d1dTK6pn7E7zFGA6Cb
         AaIaCaHU46gYx40D1pd+RgSnACzAivcSONObWsR2hIYpQYIOIow1ZZAgMrDxnBjQdrGe
         qClviddsTYE+xK0JMQx/LxpMP5MyDLEeFlWo1sU67rZnUj+DfuCZkPRMMgXRpE/G3F42
         miEA==
X-Forwarded-Encrypted: i=1; AL+hErG31A+RqQjPjK/NJlhsCowRIfnAqCNhH1KtLROUoWUFRcNQdpY1L4qS6OICz8HE4KIOIK0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFCf7slCTuKfEAPeQvhhFleHoQVoeNODLIbD/HIZOeAHLkhfYFB
	jNbwDx3U6U+MG4dGKFgKxF2r+lTEQEDHzwYlQHBsdKMvfTPvpPq65UtA
X-Gm-Gg: AZFdTZcbCVsPvXYf8TA+kOloJQESs3psy+mumH5Rs70GxGUtmkyyx6gG8kB+93sz7dn
	S71HuCXyPPQ4w6zc4BBPndnhRo0NUVRgHXe8whfoFdPx9hIrVRQbX7QWS4JvV2/Sk0bjwf/AIfL
	DcwD5lku7WtN7sYNJUYRowKML7xTJoeXSn16qfd3OAajnZNoLpjzOrh+jO9etuYUquBWG9UjaWB
	/UKbWkXwAjdfZ5Zbu0U9sh0sX/YpklKRxN2gFIXJVzheKk27G3HvLjOZp7WnSW6/YAEq4YCCBnV
	A2zZs3JqSVxA/OMrRvZw06noAr7MVSN9HkT0flyRrPIIui7xPp1EHSDTSdiu9wfV2lIJEd9zDlP
	zpniqO2wGshXoOjHxGrnYH4HbWwoA/yUytbyshP7eXcWy/YsCRg40GZ3KEF5m0wZ8rRoco/YYLv
	qcZcfghFEYbFFynKptwQWg0xNnciwBa0TkIyOoOvN/jfbv1e7BPy2Y8F8y3mURdseYl24FpTERO
	uoKOr3z/kyxbsJvTI5uKfEivOnrzInSLrz/ZftHP7vTYXJp+yyRpcJg1NdIMBshvdhmPceKbJFo
	IZrG6pvhvXsMSrgutkOzSa9Yiu0k0Z7OgOQHxrRHBV3PWbEWdqwU2hHeop4aydW9W0RNi8mGcmt
	SHSZ4N0Uh/DMAnmfQD5dqenMV+ap8wp2Jog==
X-Received: by 2002:a17:902:d50b:b0:2e4:b112:14d with SMTP id d9443c01a7336-2f1ba225b6cmr93334555ad.54.1796621165970;
        Sun, 06 Dec 2026 21:26:05 -0800 (PST)
Received: from localhost ([153.61.198.251])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b791c609sm42468695ad.34.2026.12.06.21.26.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 21:26:05 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Mon, 07 Dec 2026 05:26:05 +0000
Message-Id: <DNE91T23H6MF.38J1IOZR57FV0@gmail.com>
Cc: "Andrii Nakryiko" <andrii@kernel.org>, "Eduard Zingerman"
 <eddyz87@gmail.com>, "Ihor Solodrai" <ihor.solodrai@linux.dev>, "Daniel
 Borkmann" <daniel@iogearbox.net>, "Kumar Kartikeya Dwivedi"
 <memxor@gmail.com>, "Martin KaFai Lau" <martin.lau@linux.dev>, "Song Liu"
 <song@kernel.org>, "Yonghong Song" <yonghong.song@linux.dev>, "Jiri Olsa"
 <jolsa@kernel.org>, "Emil Tsalapatis" <emil@etsalapatis.com>, "Samuel Wu"
 <wusamuel@google.com>, "Shuah Khan" <shuah@kernel.org>,
 <linux-kselftest@vger.kernel.org>, <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH bpf-next 2/3] libbpf: Load objects with weak typed ksyms
 on kernels without BTF
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: <gg@condado.dev>, =?utf-8?q?Geyslan_Greg=C3=B3rio_via_B4_Relay?=
 <devnull+gg.condado.dev@kernel.org>, <bpf@vger.kernel.org>
In-Reply-To: <20261205-libbpf-weak-typed-ksyms-no-vmlinux-btf-v1-2-77cc642f7d4b@condado.dev>
References: <20261205-libbpf-weak-typed-ksyms-no-vmlinux-btf-v1-0-77cc642f7d4b@condado.dev> <20261205-libbpf-weak-typed-ksyms-no-vmlinux-btf-v1-2-77cc642f7d4b@condado.dev>
Content-Transfer-Encoding: 8bit
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Sat, Dec 05, 2026 at 01:28 PM Geyslan Gregório via B4 Relay <devnull+gg.condado.dev@kernel.org> wrote:
> Have obj_needs_vmlinux_btf() tell whether vmlinux BTF is required, or
> optional because weak typed ksyms are its only users. When it is
> optional and libbpf finds no usable kernel BTF, go on without it.
> bpf_object__resolve_externs() then skips the typed ksym lookup, and the
> ksyms stay unresolved.

No need for the enum.
bpf_object__resolve_externs() already rejects unresolved strong ksyms.
So the ksym lookup can load vmlinux BTF itself and ignore -ESRCH.

-ESRCH is also the error when the kernel has the kfuncs, but the process
doesn't see /sys/kernel/btf. So keep the pr_warn().

Reduce the selftest in patch 3 to bare minimum.
Use proper kernel style comments.

The diff on top of patch 1:

diff --git a/tools/lib/bpf/libbpf.c b/tools/lib/bpf/libbpf.c
index 2b188e6..595a865 100644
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
@@ -9968,6 +9958,11 @@ static int bpf_object__resolve_ksyms_btf_id(struct bpf_object *obj)
 	struct extern_desc *ext;
 	int i, err;
 
+	/* no kernel BTF: typed ksyms stay unresolved, the caller rejects strong ones */
+	err = bpf_object__load_vmlinux_btf(obj, true);
+	if (err)
+		return err == -ESRCH ? 0 : err;
+
 	for (i = 0; i < obj->nr_extern; i++) {
 		ext = &obj->externs[i];
 		if (ext->type != EXT_KSYM || !ext->ksym.type_id)

pw-bot: cr
