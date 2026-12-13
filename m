Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797201769;
	b=q62IcZ4L/tBu/J40FzvyAv7Z2WXCcgphmgi4OOQ5U2UzxwAGm3l5B17aknHcR0W55tOb
	 P40z6fEVN1YBVtLR7jaqUnlrxis6H0aPCEYvtB0dlKxqtEScozfp4x1BDS3aVji4Gu7y3
	 86szaCm0u9J7T8FAOAI6rbd9/152Z1TjITzepaju+3F93Jo5aLzRBV9JzZ+/h9M9kO7qm
	 /HGWdUhHnBgxeAT4VRK6xoBUxM7VntWrle7z9j7RTAfCklKwRFGnpeVmUaIFdi1ICpjZF
	 46k6sYRPXVgNxSYi25QJMMncd63UqTnXLIhaBkUzDYLUEwScN7EM9/lelssMVSv86HQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797201769;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:From:
	 MIME-Version:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=Hp+ApDLXgVPyuTcRSsO71HJkt06znJnHjndM2092yO4=;
	b=d2dyGxaVcCixA4zW3A+dgRI/d2WF+5z9DzW5HP+2BqlgObMk3pTWhwfZJimCtGbh6269
	 I4+wNq+D7TzYfRcGwKgUeR5Tu37ifKPmLFMEQRSEGLSN8ujkKmBPCzh/mgEH6FxKpk4iG
	 S6z7EZaOg9Kau5g37YtX4PWoSDKbB2ReIG8BoLGbDHkOaCIMw+birsDGqG+GcOmnfocj2
	 Tm9GfQgSkLl0zrY03HIKCB5YEYvssVfz3yVeQbuKI7FMFCLuVxrp6Rbasddew8tpJCycY
	 2UIHjCY1J1QfiiWuWYnmNyjwHQYv8KxYHlos4I/KhUxkKUcrJz//OmFWKzKscFAwBLA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LG0iybAB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.172
Received: from mail-vk1-f172.google.com (mail-vk1-f172.google.com [209.85.221.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E60E606A31D
	for <bpf@vger.kernel.org>; Sun, 13 Dec 2026 22:42:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E60E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LG0iybAB
Received: by mail-vk1-f172.google.com with SMTP id 71dfb90a1353d-5f0462fc534so1520730e0c.3
        for <bpf@vger.kernel.org>; Sun, 13 Dec 2026 14:42:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797201768; cv=none;
        d=google.com; s=arc-20260327;
        b=l/et5CqMowZ9A+mzSo15+i23uIE/iMY6Q05K88hRdSCpwQiJ4eMte9QelCixbBQjaC
         AhbxAmHxqO+R5aq3enLKVvBGLQuKPpt0cz12Jxq7fF1JekIA9ctWu4jdyPV/uAR3rJwc
         uHiTwy7UDPzdPKj4CclfPs9jmIALw7SatZkbfvPDAdBdF6lHpsnnc8yJe/5DDVTgeG/I
         8YC5PXUemN3BYvtak4gJRpxoabzHdI7rutgm+8Ii6QqtELpw+4QoftPAqTtj/bt46VJp
         UayUANRbFGMcB/Dai6y4hgfmJvZ4t+29CcWQyfueUJ1jU0xLsjI40TTskHNL2GWm13l1
         UDyA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:from:dkim-signature;
        bh=Hp+ApDLXgVPyuTcRSsO71HJkt06znJnHjndM2092yO4=;
        fh=DF7wuetHk2ZKJLjua6264ZuZhM47W6K7OhYNvKkaBxA=;
        b=SjHhjc8rTnza8dxIHjiL+ASpXPI+11fmmtFW7QJBJxSAAt2sDYvJazGg9qG3xAuS2P
         y6oqhL+YpWe37QZhOQJsWcjZsbKhh/yJBWw8lWNngV8CMdRcyDx6AX9PCZugT+N5tM0F
         zptwzl70hHn/rH9ihql7n8gnWmdisWEhY13/IduLZe+u/aJ5JhKgqA65keCjuggTwzVW
         WHmMRc1WTTzHiqlJiHRb9RFu325JqC5iJ5b+JYUpht5rRIWxvrnQBODC0RSt02zv7q42
         zTs4UJZVq64T3aZP9ML8Pa1tlsMPdFOTAPyihkJFnr6ukgLYYcyeZiMkpmzEDTMFWmMm
         jTCw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797201768; x=1797806568; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:from:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Hp+ApDLXgVPyuTcRSsO71HJkt06znJnHjndM2092yO4=;
        b=LG0iybABMkoUhkLvmkwXsp8c/BcU0yQzT9kmDKBCV2tXEXg6g9GwJcSFNSTDd+yV5r
         8e0AIg+yZaCybHBZ3s5jX7t55f/JcJcXU7wtpZBAzIX2jGsk1idk5v6giZaUq+CP3uaC
         odWZJWB0uTmHvv9hJsjog3jAJYRFakb/U2VHQo65dWXIob5iGMJaXvx5EyDkG0kXMq9H
         04kRniyWA+KK+Fs8ca1f0mxJr4fvKXGuv/bhRXgeJevZ2jXCjJbe+HPY1835PZmkHx/J
         ZnS4LI4nmcirV2EllX44j0BQ08NUrPQfx4/6Bn7Td1QpuDd6jBEYpqvXyZLr0NrpN67E
         hG3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797201768; x=1797806568;
        h=content-type:cc:to:subject:message-id:date:mime-version:from
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Hp+ApDLXgVPyuTcRSsO71HJkt06znJnHjndM2092yO4=;
        b=L120gr7M8MMqCr7OFyf6qPQ9PQl49Idwd+hpNBC6dF+TSWx9RgPUWgxMlCpxKa2u6N
         W3J3smjb6rIpgr62g2H61zWnqTvu3MYQiWvZDwAkHVHGH3ob4RoUjnWB/R3OO+ZclbK1
         UoXEUTC3l/Ml/sxtvYpSAzbcUCaJBMbM/z4Ho9f4S3Re9fDOSf2ml0t+bERn/uQPlYDm
         wISrcetz6XnQie2VuvQGH/cLzOum+b5jeydNxpo2d8Zf1f09ZKYlnseBjyNUV29Ktiuk
         9+oM4goLbOU+x0BDTk+t3wTi+6u4FUrU7HwFwKPxPKA8i2g6iQ/x7fUcm3LME5uYnf3B
         otZg==
X-Gm-Message-State: AB4q+uFlKnORS3MwOoDbG/Ql7Gb3IzUSs4uieXD6npwieynwBOpyrhEX
	ZmdUi/RbiIGY9g7xMgw0SZvH3nYGsenx1hASS5+X0v1ueV0v4DjjltF4B7F0cjauohp660axbk4
	dPHnnFY9kf2MvPnrtzCWBBHBZrGd1jvVruiP1g0w=
X-Gm-Gg: AZFdTZfVvGPUHwua2FPtCsrws9xiG+vHtsR15Z7/M74iSWkX0upbNJWJSMFwzM39kSh
	WmK1Df7l7ZP+eQ7LC5oFbAgCjQLFqLIN8y3O1J6vOWZT4WDh8j6txo5zkDF2Pxl32HhnK73zNgQ
	nzqIVryce22DkB6NvhZtqNlZAkSnq09DG1F68jgkp0NvJ/CTK+dgfa9gRGLO22ymAlFCaJuH1rw
	u7MzURzRKLfFQzezNmbnaowTkGUtQw/n5jP4Epl/ARzJQcyowr42+lyb0Xg2S0lGkKmb1FzJyBE
	wmSzTFTLis8f6xujVpdyoHa+5UGbTiCG1KKFkJhoxVlQWmmbWhXwAgEz4zTvUTD7N+kEvZRAbRm
	kemy35gkryDLzgAsMeSuLgl8QUIOxzRI9xNP1yLdTNfmyGKvGRKv3UWnhsbvJRWf4gZiw1wfs52
	QDEd5dq0/aaj+/8YJnaqy69ZIdC875o37RNMOmsRmctu838vukjWKKxg5ar57gqNBncEhG/BULX
	4DXHD0=
X-Received: by 2002:a05:6122:134a:b0:5f0:460c:c48b with SMTP id
 71dfb90a1353d-5f17eaaf29cmr3086587e0c.18.1797201768430; Sun, 13 Dec 2026
 14:42:48 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Sun, 13 Dec 2026 17:42:48 -0500
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Sun, 13 Dec 2026 17:42:37 -0500
From: "Mac K." <mackontny@gmail.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 17:42:48 -0500
X-Gm-Features: Aa3M54omdcmlnYca18vPIPkJHEvmtMgwFUV1w3kiLSDBs5MIowGDEsAw9xzJ_c0
Message-ID: <CABbdYBPEGxoUjcmsKzW-Z5Xh_Ms5s=T42o0o7zZieJW995YWKg@mail.gmail.com>
Subject: [PATCH bpf] libbpf: reject reserved st_shndx for STT_SECTION symbols
 in linker
To: bpf@vger.kernel.org
Cc: andrii@kernel.org, eddyz87@gmail.com, ihor.solodrai@linux.dev, 
	ast@kernel.org, daniel@iogearbox.net
Content-Type: text/plain; charset="UTF-8"

linker_sanity_check_elf_symtab() validates section indices only when
st_shndx < SHN_LORESERVE, allowing STT_SECTION symbols with reserved
indices such as SHN_ABS (0xfff1) or SHN_COMMON (0xfff2) to pass.

Later, linker_append_elf_relos() indexes obj->secs[src_sym->st_shndx]
directly whenever a relocation references an STT_SECTION symbol,
causing an out-of-bounds read and SEGV on malformed ELF inputs.

Reject STT_SECTION symbols with st_shndx >= SHN_LORESERVE during symtab
sanity checking. Verified with a minimal crafted EM_BPF object under
ASan/UBSan: linking now fails cleanly with -EINVAL while a matching
object with a valid section index still links and finalizes cleanly.

Fixes: faf6ed321cf6 ("libbpf: Add BPF static linker APIs")
Signed-off-by: Maciej Kontny <mackontny@gmail.com>
---
 tools/lib/bpf/linker.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/tools/lib/bpf/linker.c b/tools/lib/bpf/linker.c
index d537388..b112d53 100644
--- a/tools/lib/bpf/linker.c
+++ b/tools/lib/bpf/linker.c
@@ -973,8 +973,11 @@ static int linker_sanity_check_elf_symtab(struct
src_obj *obj, struct src_sec *s
 			return -EINVAL;
 		}
 		if (sym_type == STT_SECTION) {
-			if (sym->st_value != 0)
+			if (sym->st_shndx >= SHN_LORESERVE || sym->st_value != 0) {
+				pr_warn("ELF sym #%d in section #%zu has invalid section index
#%zu or value in %s\n",
+					i, sec->sec_idx, (size_t)sym->st_shndx, obj->filename);
 				return -EINVAL;
+			}
 			continue;
 		}
 	}
-- 
2.47.0
