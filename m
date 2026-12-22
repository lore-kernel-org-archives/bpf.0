Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797974480;
	b=F76MZXMygivegGn5UT8ikIP1KlrzMAmOmsLwO57tOcXprPQ2jovXrCaevFKIWTnP8Wi7
	 +JnqVEQRdnWXq/S4PJzyXiPwnC3Wl8eVTDMHDxVnkrQAR3JTM4tAtYwCDFBrJrbmIR5j8
	 Gm5sjBsaSzpjqGW2EEf0ONfIDfxKhRj19iWmg/o5mm9ktndvuapQIIzAbJz5bEc/F/NZg
	 5P24NY9vVSU96U2MJ5psBPLjA7j+t2BnyNZx9u/l5tUH31um2BUEAxnsuIbKCHIwkdRc8
	 hePU5bAUkhKn5k0iFmsYb0PcKV7yp2ZtI0QMydcKvn5p68qCebLKI7NRpDnPAabYKWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797974480;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:To:Cc:X-Mailer;
	bh=FhWFPAhlx3PkfOPSMdfzvg8lxyB1LM9Yi9ZslgJUh9M=;
	b=vuXDma0nlyXWHbNyCl8D4r5UnTeHL+Q1v6MWnThM59VZA+lbmSAnl8lNfABaoDGBQrsl
	 4Tek4FPxshFUxrRe07qVfwWTwyxQrB8U92lBWXEt9pSFGAOk3NWmYe7NFkmYzbyCN7NvP
	 4NIJwWoFRPjc0PQenxWHmAM9ICenO6HgkqjnqYMeHJb+fBAczzs6X3Fkh4ISXIjykHCHj
	 F+nLFIGN36IyTAEX5PuW7DXp1QjByKgeqbn0SItVeGvmYCIIWCMZo7WxjxDDGNAtomPj6
	 N/m8L/1f3ehWr8f2CiYOPhLAaurEMOsFOTGZvkT7sywYBGcMwOkDgSAlRjBrwX8mV0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="HK/nDupe";
	arc=none smtp.remote-ip=209.85.222.169
Received: from mail-qk1-f169.google.com (mail-qk1-f169.google.com [209.85.222.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A738B606A336
	for <bpf@vger.kernel.org>; Tue, 22 Dec 2026 21:21:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A738B606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HK/nDupe
Received: by mail-qk1-f169.google.com with SMTP id af79cd13be357-94c649bfee7so89689585a.0
        for <bpf@vger.kernel.org>; Tue, 22 Dec 2026 13:21:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797974479; x=1798579279; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=FhWFPAhlx3PkfOPSMdfzvg8lxyB1LM9Yi9ZslgJUh9M=;
        b=HK/nDupeRwdOyhlRZCbZcDXXzqNVi3FnbCV4R7Q+1AFIUn+aT3+YKGUyj52XDdBklT
         AnERu/BECMYLpIziqpv9CatJANsIhaOKWqtQ/sT/xsnM9ZlHoqtANt5zgfgiBv9vA6cL
         VLPoD4Z7GaJ0bTOtKCezHAHA1qh0KoUpLBGyzgHHjelkfEZG5aE016Zomz1Z5j/SKaMf
         VxlcCbWYL1cbSTF6WKPC1QKRkNjRCEmgtvjMVbNYhBhy0pbJhS+cRXzGVZdWJLCYqpvN
         2VuQPU5UWUXX+8L+Qf4uKMvKnvtOBNJzxxTZnFcp4BJvalttvw142qwA9QVW3pt6irek
         ic5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797974479; x=1798579279;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=FhWFPAhlx3PkfOPSMdfzvg8lxyB1LM9Yi9ZslgJUh9M=;
        b=VBcDSZjwfH1nJ+JRpYoPXdUTbFq2cocYYf0uz17a4TruzwtN4NLyYjpxJikDWWcIOu
         kVJNQZfFM3HkhTPv3alIffuRnnP/K++cWuYbk2YA5/bK4ikPTilTGmY0a3I7qVixtXPw
         JUq5G6mxnUnCiJGpCmJMMkX97EpSFYqu+a/KOvOcToYtatfMc+TJxshLLfwyqmV7AhiP
         0IMnFSPA9mE6BkhzkwWXpUVyxZwwoMejMN06/c/p7eU8hiOufEQ4KiYIXuF1GK/itKN/
         Flxg52l7TauQKqytiXwhbxJ1B8+L+4tdazHVW+Y9dwkEaEF1MFpoy4GZ9HVEffYI7yp0
         Sj3w==
X-Forwarded-Encrypted: i=1; AL+hErF094iHd/+RR1leEAQigybTHJUH1SrMB60kRJ0yY1vfJeBNjMG6KqWUXyWE6FhsNgTgt2Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uE652K9wlN3rcQcRMKko3Ep3il6arsbuCuyB2G18Y58ILXXGqPY
	Y2KXzGrxpFW7MQiAxlD29VSWbfHaiLULKGJdXw5gVh9YWK8VD7f5CzRM3TcWvA==
X-Gm-Gg: AZFdTZcV5MHEgnelw8OSMerKAbmr6too6tv+d85CNE1FEwJRHDwbYDAdAEPgAT9KKMM
	r4JnP8XfcY0/dv4C1SNKDipdazRb+Z2ELDuVNRjO5V2zpGfuXcV1lkFTHqi1G025tqqIDpQLxLk
	6QF4zJdYtvw0wuxT4pOz6RfE7VIJbgj/8gL+r50yV7u+qTYqZDKUbZgpdOQgUPA0YzQyPpJXqJl
	KhHgtv1iuGSX7DDT0i0bdcLLCGyM5X0GRZMtt52E61uFxF18hDZysrWuzF/jS1/iBNePGMJToAO
	s1UeMmjVxPukHuQAZeWG3QaZdiwgw/ILYAP5ORCbHO8Ym+I0lr+mUPBZfdet5Nbd8/btyQiLMFo
	StExQSx8S0YpxXLbIsPGTpSfeXUlOI2SgGObS0CEPE52+hjdL8Ky0oscQrMS3axBMZCzJZMzoiA
	TQdVGKOb/jKP7Ma3/Dgvpt7/7+SHLC3Dg4cNGUtO94vjhVyWNiqrhiO9yiLTUBuihNmzsxTXHtH
	6nQMTfcwGzQjnioQUKz3uY60++h2Lnq/xlWfo6yQ5oLqL7KI85XOOaba3dr0unYULD8ji6FzXBr
	47xGocVF/us1hANB2tkt/TWYIPqMCgXGw6NkEVJfJD0CybOyaL2X9Q==
X-Received: by 2002:a05:620a:198a:b0:94e:4830:40c1 with SMTP id af79cd13be357-9562e5cf656mr618359085a.68.1797974478477;
        Tue, 22 Dec 2026 13:21:18 -0800 (PST)
Received: from [127.0.1.1] ([187.15.141.23])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951dfa050d1sm919120785a.27.2026.12.22.13.21.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 13:21:18 -0800 (PST)
From: Nicholas Dudar <main.kalliope@gmail.com>
Subject: [PATCH RESEND bpf-next 0/2] bpf, parisc: Add support for BPF_MOVSX
 in the JITs
Date: Tue, 22 Dec 2026 16:21:01 -0500
Message-Id: <20261222-parisc_bpf_jit_movsx_20261112-v1-0-6ac19397562b@gmail.com>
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
Content-Transfer-Encoding: 7bit
To: Alexei Starovoitov <ast@kernel.org>, 
 Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, 
 Eduard Zingerman <eddyz87@gmail.com>, 
 Kumar Kartikeya Dwivedi <memxor@gmail.com>, 
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 Helge Deller <deller@gmx.de>
Cc: Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
 Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
 Emil Tsalapatis <emil@etsalapatis.com>, 
 Ihor Solodrai <ihor.solodrai@linux.dev>, bpf@vger.kernel.org, 
 linux-parisc@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Nicholas Dudar <main.kalliope@gmail.com>
X-Mailer: b4 0.16.0

Both PA-RISC JITs compile BPF_MOV | BPF_X without looking at the
offset, so a sign-extending move (offset 8, 16 or 32) is emitted as a
plain move. This series adds the sign extension to the 64-bit and the
32-bit JIT, one patch each. It follows the signed DIV/MOD series [1];
the parisc32 gap was pointed out by Sashiko in review of that series
[2].

Tested under QEMU on a 32-bit and a 64-bit kernel, with test_progs
built as a static 32-bit binary with jit_insns only. jit_insns/movsx
fails without and passes with the patch for the respective JIT, and no
other jit_insns subtest changes. jit_insns/helper_calls is left out on
the 64-bit kernel, where it does not complete with or without the
series. Not tested on physical hardware. The commands and output are in
the patches.

Claude Mythos 5.2 assisted with this patch series.

[1] https://lore.kernel.org/bpf/20260915022905.1535566-1-main.kalliope@gmail.com/
[2] https://lore.kernel.org/r/20260717192714.25C241F000E9@smtp.kernel.org

---
Nicholas Dudar (2):
      bpf, parisc: Add support for BPF_MOVSX in the parisc64 JIT
      bpf, parisc: Add support for BPF_MOVSX in the parisc32 JIT

 arch/parisc/net/bpf_jit_comp32.c | 41 +++++++++++++++++++++++++++++++++++++++-
 arch/parisc/net/bpf_jit_comp64.c | 11 +++++++++++
 2 files changed, 51 insertions(+), 1 deletion(-)
---
base-commit: 0021f17128de5dc0b19f1a523f448df2440d8088
change-id: 20261113-parisc_bpf_jit_movsx_20261112-b9d59d0871d1

Best regards,
-- 
Nicholas Dudar <main.kalliope@gmail.com>

