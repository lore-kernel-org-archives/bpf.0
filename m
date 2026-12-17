Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797520665;
	b=woiRxlaalXOCG1C3DWPeW9USMoRvDf7hixO34CSHZYf5Z2Z36TNxIc8N4lDJnxTUHts1
	 URkBy3yVRWl0/3dNgNteW8CtsvEJrr51zIL2VvoQsA4752L2KHiG7hD5HwbkraUnoe0HP
	 kL1lVquyxsOVpms4yKJaMiVvwHVANx1gtdAt1VABuuDd5AnJbPHDcq8j1AwZdCg2WZgKX
	 VPCX4qya6MV4/3095xm7JN6eUnCNnYcqCI57HbpS2dAn8YNys9vgaiWleJny/naqC9gSw
	 3hI55Vjsk8M8Be+NvTH7s43UDpVyCHBrLgO9bANk15V56uIxopsrDSI76aSlEXHiicg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797520665;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=iaHKVtJ0VbXh0UHuMSqnmadxvahoBGr9EoSKwEHKoPE=;
	b=vkrFQvR0bNcCrzJqH6MWBL10hl6IfGLF7MyAdiqoHEu1Zbf7EcPZxsGlfn012p4lB+Ec
	 /cYKnJV10E7/7ApwxFD4vEmugzmP2/d0tQgws6ueTfV1egLanLpUo4Kpk48MoogWJQtEk
	 r/FWUbjZltx0uZWIJRbpU0naCZc/U0meyjF4pordt+Acm2ENCKvYkqYxqmtSEGpaNwyZZ
	 6ZIRYJMoipVf6lO002BEgtmvRkxVvfjWWYe/mM52dJqbDVQQB/WvOTnDy1R41bmDS9AuL
	 kbMsYehXBSbPi6U275CezAcJoqqeJ2azgMlSrD4GwVwWUTMf7rpC78PI/dmjwaA5kFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b="vD4VuIO/";
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66698606A333
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 15:17:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66698606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=vD4VuIO/
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id EF1DF4E419FF;
	Thu, 17 Dec 2026 15:17:43 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id C57FF604ED;
	Thu, 17 Dec 2026 15:17:43 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 7486C103C1249;
	Thu, 17 Dec 2026 16:17:40 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797520662; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=iaHKVtJ0VbXh0UHuMSqnmadxvahoBGr9EoSKwEHKoPE=;
	b=vD4VuIO/W/Q3e4DzOWDRgRq/+zypQZ/rx2G2wah2uqcc82Fr0VtO2+mAmf6dqP5vbLr6t4
	DPSWVB8Zs2NkcSg5tS0elYfemx4uWRjn4DRj283BYRZZ7J3ZhGbU/YbnY8hOuBH8RUfey6
	FP704gnUNVXqax8W2OSKBngZU9gP90RMvwNEKxpfnukFWUCuEOiSsOizbPMavrFyCGlK5W
	+nfSU3AbHfsxR0wkWcHjLLpsCA0JbOj3mxv9vebxtMJgyDCqsFZLvpi7sQeBsFdRVe/4ge
	WYsipv8Ui4IXSrs1FpWX7BKNk+2GQNwG+SfzdtUgwuGfxr7nQlAVwfSqQAeRZA==
From: =?utf-8?q?Alexis_Lothor=C3=A9_=28eBPF_Foundation=29?= <alexis.lothore@bootlin.com>
Date: Thu, 17 Dec 2026 16:17:23 +0100
Subject: [PATCH bpf-next 1/8] samples/bpf: remove already dropped tests
 from gitignore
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261217-drop_kprobe_samples-v1-1-561ac9b1a3b9@bootlin.com>
References: <20261217-drop_kprobe_samples-v1-0-561ac9b1a3b9@bootlin.com>
In-Reply-To: <20261217-drop_kprobe_samples-v1-0-561ac9b1a3b9@bootlin.com>
To: Alexei Starovoitov <ast@kernel.org>, 
 Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, 
 Eduard Zingerman <eddyz87@gmail.com>, 
 Kumar Kartikeya Dwivedi <memxor@gmail.com>, 
 Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
 Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
 Emil Tsalapatis <emil@etsalapatis.com>, 
 Ihor Solodrai <ihor.solodrai@linux.dev>, Rong Tao <rongtao@cestc.cn>, 
 "Daniel T. Lee" <danieltimlee@gmail.com>
Cc: ebpf@linuxfoundation.org, 
 Bastien Curutchet <bastien.curutchet@bootlin.com>, 
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>, bpf@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 =?utf-8?q?Alexis_Lothor=C3=A9_=28eBPF_Foundation=29?= <alexis.lothore@bootlin.com>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3

tracex2 and tracex7 samples have been removed by older commits, but the
.gitignore file has not been updated accordingly.

Remove tracex2 from the .gitignore file as it is not part of the samples
anymore.

Fixes: 46f4ea04e053 ("samples/bpf: Remove sample tracex2")
Fixes: 118740b87015 ("samples/bpf: remove obsolete tracing related tests")
Signed-off-by: Alexis Lothoré (eBPF Foundation) <alexis.lothore@bootlin.com>
---
 samples/bpf/.gitignore | 2 --
 1 file changed, 2 deletions(-)

diff --git a/samples/bpf/.gitignore b/samples/bpf/.gitignore
index 298124e90c04..b5b2ba63bea6 100644
--- a/samples/bpf/.gitignore
+++ b/samples/bpf/.gitignore
@@ -28,11 +28,9 @@ test_map_in_map
 test_probe_write_user
 trace_output
 tracex1
-tracex2
 tracex3
 tracex4
 tracex5
-tracex7
 xdp_adjust_tail
 xdp_fwd
 xdp_router_ipv4

-- 
2.56.1

