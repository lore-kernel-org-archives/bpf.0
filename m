Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.134
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798783148;
	b=tYn33AgOU512x2t98sMkGRSL5DNimTyvfKWJ297cdaI9Rnk2523F4qEjYLCLa5QnF8Nw
	 MzbQc8bVGhGATYYuROXn3n5A0fSFwpJPYoJEW4OgFSaYKGwYR6Npd8tPNADFbR8P3tnYh
	 wOYJczWVidjZLfyanvs6r+NwZ1qDiCyF+YUTpUHkno0wjOElDKlcaQZU/O2ZAY3x8jclQ
	 YTiHgj/itaZN0MfGAEE6fnd9MDPgS+7YJsUxeIZ+WHst7/mLVLgnmhDUdgGeUtBsffATY
	 7VHBH7GNlqA4illId7JZDcXKtGfR2SikxJdOT7OGGpedGyksY3U3qXXFIvipJRtzsKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798783148;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=p0i4kkJhIKMaiFIbHemYpzFyKOreyyi8BJfLqCTDvrQ=;
	b=EU+oOdK7zLMU2xSPUuk6UN25HuKshueR6vKLTl/AVjW/LNW7/dwF82FtanFwss/4C+dN
	 QgJl31ooqvXXV+OGEIsNkSv4YsrbINs/CJGjCwIetQJXm4q5MegbokDxTj+nmYNPIB3qw
	 jQjTvUjhdSiurExrzYjvGDOZw2kgK/+gobRcyQONg0kqz7AMO7Ma1Nk13pMSkh7VTuODx
	 G+RNOGmzlKUd0/12qHsVkeVBr4/c1hkEI5Vn71dapQDuQX9NT+Tk+9qREseupZU7eT493
	 I9yX+FtbQ7ZVXYmeM18a2DweNUpi/moG/2vYSC55/jcnO8jDWyc0gODuP2lCavd12zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lWXm4gEE;
	arc=none smtp.remote-ip=74.125.227.134
Received: from mail-pj2-f6.google.com (mail-pj2-f6.google.com [74.125.227.134])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94E74606A683
	for <bpf@vger.kernel.org>; Fri,  1 Jan 2027 05:59:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94E74606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lWXm4gEE
Received: by mail-pj2-f6.google.com with SMTP id 98e67ed59e1d1-3bca6f0fc00so1676553a91.0
        for <bpf@vger.kernel.org>; Thu, 31 Dec 2026 21:59:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798783148; x=1799387948; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=p0i4kkJhIKMaiFIbHemYpzFyKOreyyi8BJfLqCTDvrQ=;
        b=lWXm4gEESasiJJujp4HJ8JKw4DwFuBG/mSDD/VdIAx2zPcd0nuEspVASHCf+/ZPhpm
         3SxhmyvLJ39qkzooolT2fldqfRAw39N1eyovXySFXU+7kulTSUNuNkE4h+xzPhhv2P/5
         4PQptwACjHjs2M4ONXGHLtP4gspUMn1osBEytmqe3sU06krYH+RT9PJPuQedr5dYWAsb
         dee84bM5Q4r7V3RpsSPizKXJoXC6roxy5Xwxv0b37hAoliw91aaPGJJn/UGgjxelqSx0
         y673qlO68VGRYw59B63CdhLc/hJnRR4DK2kwQYZddAodFOGYdptTK4IHUWVkmcLZIY8b
         ZGYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798783148; x=1799387948;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p0i4kkJhIKMaiFIbHemYpzFyKOreyyi8BJfLqCTDvrQ=;
        b=2cgD4pDcP6NTNd+/UI3GP3thhhd5up9Sz3vUE+R2TYnNvaWQnkyk1LaQsUdr+eg4Jb
         LoOyhDYOHj/FE/TIWixCUHUK4RgNlmEUMJhupPj4MdEe+uDhRy79aqGhuZwSozUDs6OX
         4kFnt3Dv2fR8LkzXboK5R0dxWtct9AKvYB1++5EQS+NNw9VZdvGNXDM1rPmuQyj/r5Up
         E3imvi87AI4uMExxC5Z5qpvUwoHPLBRe7w/PnB5MDFcO7hEt96g7GugpUFHCFn2tjr7k
         bhC4l/DAzBADyY+lF/kzf74UZ1PIiIWsBFtxWWoKdex6vf1D/fCkpBMuKPEchdzUlQ9r
         ImCw==
X-Gm-Message-State: AB4q+uFfc5p5/iCLA1N7p+EneeSB4mifzEc+27cbuyCoPdNEIf7bYUyT
	U2WYc83WWLFrF2P8Dhq7eC7TIMySm9uvsbep17ctooPZaGYxJHYlItYM2Fmfv6LQf3Ln5A==
X-Gm-Gg: AZFdTZcyd+2/zE9Higw9eOALculhe7LiFkoR0VKl4Ig2SyPp9n6FpE8uTT5y0WyY9Pf
	VWCQeawLen5Zrq4tga2M1qMPgbjBwUs66HCohxa5iT7hjiigtz2QXGvfbpQpa+F1C1dFKacmY/M
	mz43gbKSPPm+XwIlG41iEwrA9RXdEXgy1c09WOIYNd4ATjCpwg/igu3V+qoyAXhq8Iuh+SXpRUZ
	5ufZXkKkfY9uVxBvqTHXfxt2V5CzS4Fi3kzmpIToZvEhMrerWnBUwIsw5Gmg8HgJqNTtDJe6LA6
	rB3j5fBrqCFCSQ4bI791VWfATIqw0zIo2GesPy3eqidikHalIDj5mCZK/f3fFoH4z6fBG/BhMU8
	f4aNdTAva/9YgPopJmi7v+r9FnsdcgP5rVeseBDnpYt6IPcrpJGNfnuGSmKqMdWOk+vcT3AJqsT
	6TLz4HlM88c/+8Ljpd61fKouYSxulpLZ+d8pMCjVrv316KsmeO/MazXZfChTxZvcaG4Jrlteu4X
	ftgzvLA+bJC6OnOyHPlzgi2/7QrwE+BPmRpO3QhjV6QCFH91kk5cmN6NFjsGhOM7BIOl645ztQD
	0MG/+C44VD1ts6Utf4THTb9IVLMn2MzvsW1FeqX9D/h51jwR5OF1KDvOQWs=
X-Received: by 2002:a17:90b:568e:b0:3bb:fd09:9f30 with SMTP id 98e67ed59e1d1-3bbfd09a3ffmr17411474a91.44.1798783147761;
        Thu, 31 Dec 2026 21:59:07 -0800 (PST)
Received: from VM-0-12-ubuntu.. ([111.231.166.127])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcb508ed91sm10393684a91.3.2026.12.31.21.59.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 21:59:07 -0800 (PST)
From: JT Wang <ewilde1311@gmail.com>
To: bpf@vger.kernel.org
Cc: JT Wang <skyman-wftw@hotmail.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	John Fastabend <john.fastabend@gmail.com>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org
Subject: [PATCH bpf 1/2] bpf: Accept bpf_throw() in a subprog of an async callback
Date: Fri,  1 Jan 2027 13:58:57 +0800
Message-ID: <20270101055858.3684963-1-ewilde1311@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: JT Wang <skyman-wftw@hotmail.com>

check_unwound_value() doesn't check the thrown value in an async
callback. It looks at frame[0]->in_async_callback_fn for that.

A static subprog that is verified on its own doesn't have the frames of
its caller, so the flag is not seen. If a bpf_timer callback of a
cgroup_skb/egress program calls a subprog that throws 99, a valid
program is rejected:

  At program exit the register R1 has smin=99 smax=99 should have been in [0, 3]

The same bpf_throw() in the callback itself is accepted.

Keep non-recursive static subprogs that are marked might_throw in the
frames of their caller when that is an async callback.

Leave recursive subprogs as they are, they would run out of frames. They
and their callees can still lose the async callback. So can a subprog
that only throws through callx, as might_throw can be missing there.

This patch and its commit message were prepared and tested with AI
assistance; I reviewed the code change, commit message, and test results.

Fixes: 8fd58560b71e ("bpf: Verify static subprogs on their own")
Signed-off-by: JT Wang <skyman-wftw@hotmail.com>
---
 kernel/bpf/verifier.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
index 03817f2f7..6e52a39ee 100644
--- a/kernel/bpf/verifier.c
+++ b/kernel/bpf/verifier.c
@@ -12222,6 +12222,12 @@ static bool func_is_on_its_own(struct bpf_verifier_env *env, struct bpf_verifier
 	/* what must not be done in that callback is refused by looking at the frames */
 	if (in_rbtree_lock_required_cb(env))
 		return false;
+	/*
+	 * Keep the frame of the async callback visible to check_unwound_value(). Recursive
+	 * subprogs would run out of frames.
+	 */
+	if (sub->might_throw && !sub->recursive && state->frame[0]->in_async_callback_fn)
+		return false;
 	for (i = BPF_REG_1; i <= BPF_REG_5; i++) {
 		if (!(live & BIT(i)))
 			continue;
-- 
2.53.0

