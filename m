Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797263915;
	b=NATdm+NuBQxAGYTxEf0Mx/b2OruyqVpy1GaAD1UsHuLB8lxWIomS8rS5qdy+bcGAfXLl
	 WT7XjZMxFo+JueHMh2lj1J9rLr1wFwfq9Er9W3GBAixjuGq38V9TNSjM9ne1lTfw7R8eP
	 IpyjlJa2kkZDUx6Yl3mkjr1M4kpl+/Ie4otuHO+eUsXGIY3F7J4xNrD/9wPt99okrcoj0
	 cDUtzxkY98DNmGitmizYk2tQ8FvIa1mKgKa/XkC5Tbf//NOw1gs35Y5aQAdok1h7qIZwU
	 2RQSWSV1deItOH5FxZXpIe3IpfHSjh3xUYEapoDXmlEuDifryFBw+MjxIk1WrSfya6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797263915;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=QL6grfyR//fkpXMyN0Bl+uGM1NQzJjdUIClLhSG9vog=;
	b=bOHx3Iox/8H2B0lMnnQ8W2zDLNgKAe0R4xnogOZc9Uczszu3VEm283RugmT0RA3gKpF4
	 YHcx0pANsA0zK0XmJ23zaf5uRIoEzQHensD9+T7O6VimW69O19+2YqGSsFlrkuPhXT1rL
	 qXmrEZhAKEK18+5l+MclZxcCwWwwIJPf2Bv8bwuuXo+acbsE/oRE0UXD4TrA11Hyighvp
	 M0wPjY7kG5WYjJAVI7xxrbn+UO5CspEXUmx8qvC/8fOAJzJz3oX1x8PzOH8/VEbAi2NtJ
	 9dGcLaviQpDkadEVVbict+FdHQugbtJn2yTpesGQZ7SujbSLE3Bq/2j5AK7hgmX41UA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KKhebW6e;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CD9A606A329
	for <bpf@vger.kernel.org>; Mon, 14 Dec 2026 15:58:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CD9A606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KKhebW6e
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bc37c1b6deso18807385e9.3
        for <bpf@vger.kernel.org>; Mon, 14 Dec 2026 07:58:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797263914; x=1797868714; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QL6grfyR//fkpXMyN0Bl+uGM1NQzJjdUIClLhSG9vog=;
        b=KKhebW6eEeXYJy3tBiMOWQODD7i80fKhRfnha4SjERSFex/gY5ORv+3qZzdOueX8PN
         B52v4yIykm01fETAhhPC3c4Dh1WRIxGMm5xvN13ZifpEPScNbmFzujliUATIF2NpQJzK
         WDFK3Ll1LnPcUkannPhivpiq699obk17SAETdwYYQKcCTxFv2Q67gjd1UYh20V+sxjhv
         735+yYZUPDim6mDdOOeg9sEXSU7zVkvmFVpuZoQs1OZcsWh1+OZg0mZI8PgZgMzB1zAh
         XjhWuSHZ/xtBhNFco+756+HUv0M6ZW0q4iQwBPXTW+sIi/ARpsp5kyeWhyw6zfmaguCR
         Isfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797263914; x=1797868714;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QL6grfyR//fkpXMyN0Bl+uGM1NQzJjdUIClLhSG9vog=;
        b=SUspk7zV3sKefB6qXnalreWfZgyizV73k99y5KQD5dAF7cUrYwPE1SBERzjU9w4SYn
         H08/klEJzJ3iB4/7wNpWnibOwyJt1WbxX2djaBjsBL7ilOae/B6oZAWbyzrE399QJqAM
         tw13wuDDvJ8xxOIqk8Cal9jKRt0tuIM67vKL7MaLVL5LmkTVuSqClh6McrB8z0V58vPJ
         nEIllZYCu9tROx8hNXEpTApOcKUoqLENAJ3iZDNhsUuY0gPj1/i/YGY4Mw4FQi4TdPe+
         4oxtGzrL3fBEbm8ZL5ffkP9fF20/y6yN4AsaukAX8fHC4FGCrvOt0FfwlNdNoDlM8t3w
         OIqA==
X-Gm-Message-State: APuU4Z+eONEyuAs5PO17Zu4fuL9cUwwXaJazQtHMvXAmK1emER8uo4PJ
	QJUmwJbioMWF/XWdUL+6l87IV9GLk60H/tV37P3H6IstdxXjtXdM0NydxSl91GIC
X-Gm-Gg: AZFdTZdupbubDCZ2gqLIp3xu9DxPkkn3sQY2wJE6qmSSQkwXzSW78CpBLSHWgtJpt37
	lqYDvzfb175dyXJz0tOF0gkuiLfmGlyXRlpLMGB0XINLLJoQVvPqTcX9hscPZlhIhAh1bH6GmhQ
	b14VD/1UqQ5A+DU0qtaYwNe56cTXMPV4vYyz2teen/S4vOKpcKsZwH7QlWMQICbwq7EKDzK1gHf
	zgyPuzWsFzg7YVojNSdPADB24q8HxS9uIYfZFS6CI0wfqu4uDMyuw2bQZrIvbDBS5hmOHE/dNTc
	UD4bOynJWAgXfxYMAy0cuLhxwJWtdvNbN4oNmJONGCTbB8CKibXo+P7Qn+eKbZ9iVwwHAMC8RvN
	IwJmhK8ghK6o6pAHqUE47qKxxBSHIuFoA1WNIe4mH45cG+RgzSBJFmFG6hUmfa3YhiX3A/WLsfH
	zFYXkAEY8RDLEKeP/8E3F4sTfogm/Og68lRDeZCO0QIhEa2EmBBPuhxKi5x+EQGiDQXJE/u9nVC
	DZQbyg16L3ZQRQ3Ax4gALi4VbP6rxVLYTwzsNBtEHAUTboWwt1as1pBmfWKJ8rskVCddozT0Wm2
	+Sp6acbfHBvar57SZsdSKPjTwXnm8UnGXDtFuGn9WoZ/A+8=
X-Received: by 2002:a05:600c:3e0f:b0:4a3:5991:718 with SMTP id 5b1f17b1804b1-4bc34d620dcmr132729775e9.16.1797263913696;
        Mon, 14 Dec 2026 07:58:33 -0800 (PST)
Received: from localhost.localdomain ([2a04:ee41:4:b2de:1ac0:4dff:fe0f:3782])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e674706b57sm10959583f8f.30.2026.12.14.07.58.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:58:33 -0800 (PST)
From: Anton Protopopov <a.s.protopopov@gmail.com>
To: bpf@vger.kernel.org,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	John Fastabend <john.fastabend@gmail.com>,
	KP Singh <kpsingh@kernel.org>
Cc: Anton Protopopov <a.s.protopopov@gmail.com>
Subject: [PATCH bpf-next 2/2] selftests/bpf: Test fmod_ret on a security hook which returns void
Date: Mon, 14 Dec 2026 16:10:23 +0000
Message-ID: <20261214161027.186610-2-a.s.protopopov@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214161027.186610-1-a.s.protopopov@gmail.com>
References: <20261214161027.186610-1-a.s.protopopov@gmail.com>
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

Check that an fmod_ret program is rejected on security_file_free(),
which returns void.

Signed-off-by: Anton Protopopov <a.s.protopopov@gmail.com>
---
 tools/testing/selftests/bpf/progs/verifier_lsm.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/tools/testing/selftests/bpf/progs/verifier_lsm.c b/tools/testing/selftests/bpf/progs/verifier_lsm.c
index 8fbf7862265f..4b2879edadf3 100644
--- a/tools/testing/selftests/bpf/progs/verifier_lsm.c
+++ b/tools/testing/selftests/bpf/progs/verifier_lsm.c
@@ -127,6 +127,17 @@ __naked int void_retval_test2(void *ctx)
 	::: __clobber_all);
 }
 
+SEC("fmod_ret/security_file_free")
+__failure __msg("security_file_free() returns void and is not modifiable")
+__description("fmod_ret bpf prog on a hook which returns void")
+__naked int fmod_ret_void_hook(void *ctx)
+{
+	asm volatile (
+	"r0 = 0;"
+	"exit;"
+	::: __clobber_all);
+}
+
 SEC("lsm/getprocattr")
 __description("lsm disabled hook: getprocattr")
 __failure __msg("points to disabled hook")
