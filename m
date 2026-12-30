Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798666471;
	b=HrixfiEBVgs8VKDE3kxFNVencmCuFoi++IgCN8es74L/iruKCmwaKVSAnNBsejWw39qt
	 xN/mHDnocreIEv7nyDnkH0P27smtTQLOrEqJ/ulV47rIXf0rD7P7GcvGPxjHFRTIpfUdW
	 wdjM8l6cHfcm0kfYnOziK4zLliiitQsngBP8BZW+bT+MkaWSXVgcFWBexqnNhUUWs13il
	 XDAPT/Vs4fG2eJgK0ZiTk1Kz7TDmqhrKhzo09B2S99N2qw+WQWe6WofxUUzEudmHvQXU9
	 RzRDVWPtiPtf7eByPz4XoJgEdA/UHUjy9ixqVx3VQ1MI9nEIn5hEU/pDhGOVpHt78Yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798666471;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=0onbn5uwUMr7SVdjq6P2ZlveYchP2Xos3ngARUMPXbY=;
	b=jlMYHl3PFbDftXjAUNqYnRNLk7zKabw5RvFoOQb69MnXFR9H9j+hULqKf2jOh4GssA9k
	 gZ10c250fy48tiB2N+oyiAGC6IYFvZj7xVpRFeZ5vyLaOVPPl4LGuw3WLR06eG41V//xe
	 xfpEtPYRhdGrus9BErFQSzuLlGxOM/QcX1cjhmkZsc3xUTNynFzYuuo+armLAIBWhtJqu
	 oWB6CTs8kvge02W3gskBuJwBlVFoFnkbOCDGlORPozp8DRRIab0iDXe7pTMkzOEDfFRvt
	 dQC0D32HxTYW3hke3NxydUIvPzMNijk1X3olcwJaeCsNt8nubDq2fLxy/zwq+j361qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PGPD3Tu9;
	arc=none smtp.remote-ip=209.85.222.172
Received: from mail-qk1-f172.google.com (mail-qk1-f172.google.com [209.85.222.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABC3E606A31F
	for <bpf@vger.kernel.org>; Wed, 30 Dec 2026 21:34:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABC3E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PGPD3Tu9
Received: by mail-qk1-f172.google.com with SMTP id af79cd13be357-94c649bfeb0so847188685a.3
        for <bpf@vger.kernel.org>; Wed, 30 Dec 2026 13:34:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798666470; x=1799271270; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=0onbn5uwUMr7SVdjq6P2ZlveYchP2Xos3ngARUMPXbY=;
        b=PGPD3Tu9dIlviPEKFbmuRjUH9X/mHeR64Ax8bOkC1dkQIyrP08sQGsrhIAmLP0gxOe
         34MVoK+TX/imceKofRDHDcoFt5cHzr7ZI6HyTcfcP0IHz88U/OBhq8io+3C1wv1KUQwG
         FhefheNg984JMlt2ir+6JPPPk4lLViMvY4yR8MUbrCviENnw6dejPlunSdKPYyPvvscx
         8hZNL/2xofoN/o2rGeV3RlJNpZrNG56enGVfPMDMfZYJVVp2GWP/YyMcacarQNAy64Jj
         66cTuifaLGEgTdS9th8J/OQEcugae4b8xd9AK5vTK728kNSeinEjdfVFBEHNtbW6cNDT
         UZwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798666470; x=1799271270;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=0onbn5uwUMr7SVdjq6P2ZlveYchP2Xos3ngARUMPXbY=;
        b=ekOzEAUcMhOUrEoZZHiiJmv7vwMuErzUyD7EWsrMV5rn8EYZo0WldnvY/waKTvP3Tn
         NwbE2N2z89lnJp7Pu8THGiPcy5uYvzRbsjDerfoRSUtMwbWdno7agxEaEQZDXbGLetmh
         L3fb5fWM1Bjp+0T9aeHsOuKyOPHdTlzw9bm1RVmjLlLVQ9FYOHugLhkmcBA7j3ni2dCE
         2+stjCq5OBBTiab/AA/4M6usUzvGKe54V4hzNeEfxfxtDDOi/0724eupkGlaS4SiFUpK
         MFcFUeMM6MaYOZrom++qg9YGUPSgBmirc87bUjBfDns3qhNCz2Huqalj2/Y5PCSQsMPy
         0iaQ==
X-Forwarded-Encrypted: i=1; AL+hErHsEqicN8dmxVBiiKkVMi7Qow/1lj5RtqLt7qOslEcd3YFOeBQKjIERRvfilJth5nFeZvg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGaObHRUkBuN4/xpNDKbxCHVAjbe5s0sGKE5MeIg1vL//NLzrVz
	e4X/OTpH9lPRfzrlwTrWTK5RlHi9es/umQ31NbxGTi6371vdg3QybQt4
X-Gm-Gg: AZFdTZdqp8PAZVm2I2YneRu5O6M9MKBd1opFd42GO/JbIfIphEs5xx+0EVsxlnRJ2IY
	cMd8CziFRcqv9f5kDS4cGn1Zcz7DPBALZHucjCoQJCsB4WddIUOCPYdsBgi64rHvSw2zQx4xBLu
	NRzLOeA2+8KGb5DL0WjQzprgEhCy1vePyKlZtjNCeAM6W6NeBovpon4IDf4LFR6yVfmWxmm8b1H
	DqjWlp0xZYZnmxSmpBXvot21Hwim6fbjJK7X4ZQezAsnGcm/eMV/O/FippvUS9NYBnZxaQLvAqU
	txpay4/xc2AdAV4JbzarWzjLJNyCO+jC+7L5rmq3C2CrGENY4oEa4Gk9ShmTqVSOB7dt2E8hydS
	mdj7JlgYfLG/Sa5Qwq2epTCCtK+Pgmiae25FEj0zWJgxMTpEDPsHHqJPbM+xFXFbnaLFNaE2uS5
	SzCEh4XLxpcd55RAuvvPw9zkHu83hEVSzDQ2eWvkaZ7NLdT+lbn/FgWovaECkIIRxoWjicXfJ3n
	SdL9J6YpPUoCGzML8/JV5Udz2UHUfa67lA8hMn0RYB3ceuqd2NKFmt98AvqFEk7yzZlXyOMNa3Q
	l8ejFE9WtecmWMkG7SiVySGg5AwQL034vVKiaCWCpNxU372JIo7kpw==
X-Received: by 2002:a05:620a:1997:b0:96d:67a8:fa9 with SMTP id af79cd13be357-96d67b770d1mr131272785a.65.1798666469696;
        Wed, 30 Dec 2026 13:34:29 -0800 (PST)
Received: from [127.0.1.1] ([187.15.141.74])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-952f9580240sm2581754985a.40.2026.12.30.13.34.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 13:34:29 -0800 (PST)
From: Nicholas Dudar <main.kalliope@gmail.com>
Subject: [PATCH bpf 0/3] bpf: Unclone the skb for kfuncs that write to it
 through __bpf_dynptr_data_rw()
Date: Wed, 30 Dec 2026 16:34:14 -0500
Message-Id: <20261230-bpf_crypto_kfunc_skb_unclone_20261229-v1-0-cf9b6eb8bce1@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWNUQ7CIBBEr9Lst8SWBk29imkI4GKxCoSlRtP07
 oL9mrzJy8wKhMkhwaVZIeHbkQu+QHdowEzK35G5W2HgLT91vG+Zjlaa9I05yNku3kiatSz5DB7
 lbvGBiX44C2UROy6gbMWE1n3+P1coEzDuJS36gSbXh6ppRch0Ut5MtSri8aUoY4Jt+wGT14awq
 wAAAA==
X-Change-ID: 20261230-bpf_crypto_kfunc_skb_unclone_20261229-53975afee125
To: Alexei Starovoitov <ast@kernel.org>, 
 Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, 
 Eduard Zingerman <eddyz87@gmail.com>, 
 Kumar Kartikeya Dwivedi <memxor@gmail.com>, 
 Martin KaFai Lau <martin.lau@kernel.org>, 
 Vadim Fedorenko <vadim.fedorenko@linux.dev>, Tejun Heo <tj@kernel.org>, 
 Christian Brauner <brauner@kernel.org>, Shuah Khan <shuah@kernel.org>, 
 Song Liu <song@kernel.org>
Cc: John Fastabend <john.fastabend@gmail.com>, 
 Martin KaFai Lau <martin.lau@linux.dev>, 
 Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
 Emil Tsalapatis <emil@etsalapatis.com>, 
 Ihor Solodrai <ihor.solodrai@linux.dev>, bpf@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, Nicholas Dudar <main.kalliope@gmail.com>
X-Mailer: b4 0.16.0

bb72c2866831 ("bpf: Unclone the skb for kfuncs that write through a dynptr")
made the kfuncs in dynptr_write_kfuncs take bpf_unclone_prologue(). Three
more kfuncs write to the head of an skb in place and are not in that set,
because the dynptr they write to is not their first argument.

1. bpf_crypto_encrypt() and bpf_crypto_decrypt() write the output to their
   third argument and, for CBC, the next IV to their fourth. A tc program
   that only writes through them changes the data of all the clones of the
   skb. The patch adds a set for kfuncs that write in place,
   dynptr_data_rw_kfuncs, and treats a call that passes the dynptr of an
   skb as the destination or the IV like a direct write.
2. bpf_cgroup_read_xattr() writes the value to its third argument and is
   registered for all program types. The patch adds it to
   dynptr_data_rw_kfuncs.
3. Selftests: the translated program has the prologue in all four cases.

Tested on x86_64 under QEMU with the selftests config, at each patch:
verifier_kfunc_packet_access, crypto_basic, crypto_sanity, dynptr,
kfunc_dynptr_param, cgroup_xattr, xdp_context_test_run and summarization.
The new tests fail without the fixes and pass with them, the rest pass
throughout.
A full test_progs run at each patch shows no other change.
Also with a tc ingress program for each kfunc and a packet socket on the
same interface: without the fix the packet socket reads what the kfunc
wrote, with it the bytes that were sent.

Claude Mythos 5.2 assisted with this patch series.

---
Nicholas Dudar (3):
      bpf: Unclone the skb for the crypto kfuncs
      bpf: Unclone the skb for bpf_cgroup_read_xattr()
      selftests/bpf: Test that kfuncs writing to an skb dynptr unclone the skb

 kernel/bpf/verifier.c                              |  32 +++++
 .../bpf/progs/verifier_kfunc_packet_access.c       | 155 +++++++++++++++++++++
 2 files changed, 187 insertions(+)
---
base-commit: 204d9a62039b78714199e4e77b03d07618af1f3e
change-id: 20261230-bpf_crypto_kfunc_skb_unclone_20261229-53975afee125

Best regards,
--  
Nicholas Dudar <main.kalliope@gmail.com>

