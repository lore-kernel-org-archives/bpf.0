Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797203204;
	b=soj1BWKDpAeHmXsf1ZPKFkWAUzsOdk1IGxph2ewzCKIxIa+A0uQ9C/6Q4CBAhKA6jEDa
	 sbBhMi603NyfABWd6ff5KPY0yNbDQcHEWUYlVw+dJAPiLySXM3BA1suMUCxtfafKc6Wti
	 HDdZ0bHBhI48OSsb9EqcWRmKHg+HpxcZaTbKhM5FczHvjxuzWRtTTEZr1FqaIPx6I1SDi
	 6GlpOpZfqo63L0fiKEkWiX5RPc06maAt0gDyS0Yr9+UwHosWYncEnEC68cIUMfOJvn5gt
	 DmpDczDujgQjuidy6s89d34MvVA1lzC0NxIQuExgslAozYAP8YeK6XuDu55tb2/aIZg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797203204;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:MIME-Version:
	 From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=d7h1eT3fFCZAEe0l+1j8NNgTBxnM6rm72R/XbsZRQSU=;
	b=xUfyJzwiylDNGwJ4MtWrZ16mjVdgHeSeQ369bc27u8NQMaUt+bwFvQh3H9OwHb/T4ZpR
	 hFm2z1QkYMxs2NjjSC2jH1cHXJ6XVlS10XCGjV5Sppbvn0ajHUxBTbkk+E/BCRfa3s2Vg
	 W3PJCO0KB2bm8HAe7kdtBRu0hV+AccYTB36Sp0PzuHQKVulLhkwmCgJliyVuYVRut+9Ex
	 hYu0EQrKZTtpIo1yLfVft8cJCjw2PKrqArrle3PL7ja31w9Q3/92ZR3XM1Gund5xUlqmU
	 kJlzu6KYnPHUAy9IsEQGXKM8PVVUZVSLb84JYUd9gcAHRU0gNTfIYr6Kqq3WPnHgd6A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="O/c1F5LW";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.173
Received: from mail-vk1-f173.google.com (mail-vk1-f173.google.com [209.85.221.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8246C606A31D
	for <bpf@vger.kernel.org>; Sun, 13 Dec 2026 23:06:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8246C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O/c1F5LW
Received: by mail-vk1-f173.google.com with SMTP id 71dfb90a1353d-5f04cf66b67so845335e0c.3
        for <bpf@vger.kernel.org>; Sun, 13 Dec 2026 15:06:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797203202; cv=none;
        d=google.com; s=arc-20260327;
        b=bX1JAhN65EinCvhftk2qBcB8iGZC7x48R7BrIxmPqmfV4osElvxXLppj0oq3uETHVX
         Sl1cL9OcOPuzoF6xB8Iyi70GmdVgIVI/coLPXheMGVb4U1apnUDBFLpB4EZUY+52FAHH
         d50gFT4CkXk4crgAjRyeAiov+OQ7bAVe9IhsrAA5hMPmO3Pa8sYUwicAtRdIeTG6O5ax
         MDP7mKibz7aWcLOvZZklpFfIjUP9aVW921CITIonXT26Gh/OWFqcm33D5/fJjlju7Nr+
         cLIx0WxzC7nTVWMvJYzxkDkkarDYX7aMrzUZREQ3y9NCir3Y65uOWBqeS7XUdLW+jYWg
         Afxw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=d7h1eT3fFCZAEe0l+1j8NNgTBxnM6rm72R/XbsZRQSU=;
        fh=DF7wuetHk2ZKJLjua6264ZuZhM47W6K7OhYNvKkaBxA=;
        b=kvZDRlcMweehDNznhUS16Tb/7lZvX9EpP4/1lhvkzLTr5P9JbFnsSrgYS99aDe7uO5
         tDr/+7yYXnWHA26BWZFnlceKdR66bD+6bSNb7EK+KR7//+a0OB1wYZHBjhUUeBeHo3Pe
         +Qfik01bthdCDezTM2NpmrMq4ABTtNr2w3wpuzbCtz7qMLFGt9RFebvuykwPZDLo67qo
         Dtpfc2Z7G3NzjmxybJdg01mSgf4H16b9ci17JX5kmf5XAWilgJiowTdUl0yF3N8T/9eN
         62rlvcDNTV+xstqmDgMYTRbaMi9lKegXxeuBxUM/5W4ufhK/cNreOnjV/q+D5gLNFYme
         QEig==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797203202; x=1797808002; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=d7h1eT3fFCZAEe0l+1j8NNgTBxnM6rm72R/XbsZRQSU=;
        b=O/c1F5LWt+1+u2HBcT25Bn/YH20Q8kWNmwTopmyv7ErnDZ9ofMYTVzprqRoUoRR8+L
         XJi1Ku+l4Ftvr2aLW6MG6yVW0i6E7BUp7xb13iX1hV84wKHR2wPOCtGpIUSYzAHB0Ec0
         8AEkrZhYb+K9F9h8LJk0cVs9eCmHJgYMt68v+ow/10SL1i32KcdGxr4f8U+8r7ZPt0sB
         /GtLCMUopfvR6iPgMcFThHhp+9dtgyVQFRF7n67z/AMrKVe+a9KemQdDWouBPnCSWh43
         uLNNWv6rwnWdM4LR7QR9iTV/fSmr75BTvG1gLMHaDs2vkZlOJQEALXfCJOqnEb0Dr+/P
         x8Ig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797203202; x=1797808002;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=d7h1eT3fFCZAEe0l+1j8NNgTBxnM6rm72R/XbsZRQSU=;
        b=XADTDQV/5bU7e+XKIE0AXf6dH2CdtZw2MSNnC4J3HsrgzkVKZQ28b49GyjH226UlcJ
         ErEdrIn4gkwQYIhiyTegACAo9P6AzXYc/2KUT9+W/ribwObi8YbLdTIY0A/UUxS7zk1U
         z6E29gKjBs/ULPD8deRNlOrzdq5pJLl6ysCSIwovRfsN6DQ0wtLFwz7WO4KOIlf63ZKL
         reQYltSKtJawC2Vy69l70gs8alNizSftwJIu1Szac5am228Ml5Y4d/VejzFbI+rDZOff
         ZtY8a3nIuG6/731KtmknoKAnZYVjMql084lA4jkNjER0nVzWoy2nGZuq2dpqUCi0Jvb+
         077w==
X-Gm-Message-State: AB4q+uGblGZ95MUC5Ya7c8ZyzMwJjubDaHDXOQh6F/0RsviRT6W+QEkY
	lH6FNrJ6UQO30re+V6Y2PIqXe1Vjlv7Xx9HmPeb7Gx+qb95gmadjfMqVVsuwAOycMaM3dDHpdrY
	MFdsJsaBZSfaPpsVtmOYnX9eRCSQody38Dis4Qzg=
X-Gm-Gg: AZFdTZeGBfiIvKQz9L/ilyPaNREqnsO/nezmKQeHhzi/jSvJzO6CQoAtkcFb3TmIuT/
	x/HZikub+cmPMWMUPLCidbv8XuxPJI3zQwQcZqGv9xryBKynWbZSx7EW+RcFp9SMMAzxMPaK0pT
	LWe+vwsE7mO85yvwa/8R4MV3O/AHiTb8uH8OAga9ICNHmzHSuv1AE7Nk0HoZDmGVSiY0fZCNly0
	N/RtaLyXETrlTBXDV8ZPpExJb7pvd+6uNhZkjErpCqb7opRXEcPP7y9djIkP0WTm+rJ8pCKqbXF
	wGg4zw63gIA5LuQiX3zM4ZUZDdvl30ZCFFzZE+ZGgqSH5L/J+vAOZ2AwwSSnKpbQby1DgWlIcTL
	HIL98Hh6jBQqZhIlDgqwue2R/kVkEKQJxAI8KhzaVBaQIvpCHHE+FhTgNHOlwepXqA4Oa4UzUpR
	dnXiuAvJX85Rtloj3YxpNr5PJ1R8tGEujHEw7PAv8cjNrbp9LBVVCjMYAhHl5CggSV28m+VyNDB
	DbySnM=
X-Received: by 2002:a05:6122:7ce:b0:5f0:494a:2672 with SMTP id
 71dfb90a1353d-5f1802192ddmr2493236e0c.4.1797203202290; Sun, 13 Dec 2026
 15:06:42 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Sun, 13 Dec 2026 17:06:41 -0600
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Sun, 13 Dec 2026 18:06:25 -0500
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: "Mac K." <mackontny@gmail.com>
Date: Sun, 13 Dec 2026 17:06:41 -0600
X-Gm-Features: Aa3M54ry0D9vCfzKD2wJHd1KI9XyP-kMSQtOR5HEXRRFzXujJ24bXBQyhCNq5UU
Message-ID: <CABbdYBNf7EruhAMeEk2hhB+-mVh9L=hVtdBkHKa-f1FHdoPWiw@mail.gmail.com>
Subject: [PATCH bpf v2] libbpf: reject reserved st_shndx for STT_SECTION
 symbols in linker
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
v2:
- Keep all diff lines under 72 chars to avoid mail client line wrapping.

 tools/lib/bpf/linker.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/tools/lib/bpf/linker.c b/tools/lib/bpf/linker.c
index f3f71c4..5ee3ae9 100644
--- a/tools/lib/bpf/linker.c
+++ b/tools/lib/bpf/linker.c
@@ -973,8 +973,11 @@ static int linker_sanity_check_elf_symtab(
 			return -EINVAL;
 		}
 		if (sym_type == STT_SECTION) {
-			if (sym->st_value != 0)
+			if (sym->st_shndx >= SHN_LORESERVE || sym->st_value != 0) {
+				pr_warn("ELF sym #%d invalid STT_SECTION in %s\n",
+					i, obj->filename);
 				return -EINVAL;
+			}
 			continue;
 		}
 	}
-- 
2.47.0
