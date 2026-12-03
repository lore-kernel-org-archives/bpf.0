Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796262533;
	b=GfBKAU7AIQkYaHF7ISytZok4pCIIrrl9YOQKNp1gspg1RH5c8NofHqUvB3JNMBHRvcx4
	 ofp0wOfYC7hlyb967xY30iSu4pOM91hWBKe8Vlf3spotqxcBciZJ5YXnRXo6ILSUSz7xK
	 uJ4M9mVdv5bjFlh8cgYD7H3mb8dmreYzaHSeGQBQS/izEDQ1M/aprhCb/sCUBVQX5nzMD
	 6asVWxdctxXJxO2m8a08p0CiPirTmRsDabts7G+OVyGHMzoXIzi0c6uHn/dJhH2zXQTuI
	 qYD4Tfcnr+keScmryR9b7rq9sVh7P7CuaEcNTBqixO/4rDvHM0FL7tnmxV8ljpjDmHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796262533;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=CLQ4yU763++i0NarMIHhtB7JeeMjLrsKZybPpCMPD/c=;
	b=X3OwzL9UsvVc1lyN577pdTNcSYlfuRJwdSm7sB3dDBGjrJ/dOdL7n396IyL1BVVHXKuM
	 dCqb4lh0w7+OycxQAYhKX8F76jRQZR+pi+2Sh8sKsL6s9qZq8JiCSnJeiqH968CHvOfE6
	 Wt1ZSF7N0pxMITBzjQ5w+j1Z0BH6XM0TsnjXpNTSLUmf0pSjs7gabfrZ1et+JDPta7JtE
	 Cb3ANx52r/8ohk1nF4Qt0vFRVmZ88uE+uJWd1LhoBuFQeiqMIzNcYTySuXuH/UJJv3bNc
	 Erjw2oS4Fqxjy5EBztq4pXmZvIGAWLYThjDKgoDmAn2N53bUagUbGjmN5/KIgvNQ4Xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yGOYs4yz;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E048606A322
	for <bpf@vger.kernel.org>; Thu,  3 Dec 2026 01:48:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E048606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yGOYs4yz
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f04244c3d0so105484065ad.3
        for <bpf@vger.kernel.org>; Wed, 02 Dec 2026 17:48:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796262532; x=1796867332; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=CLQ4yU763++i0NarMIHhtB7JeeMjLrsKZybPpCMPD/c=;
        b=yGOYs4yzzAr8jJyD3mpk9gEGOvHBfpNzJq0hCX+Dbb1LUcMV6xuuJmybm7QBwX78P3
         UGI/8rBD5Ex+OTFSwMz8WYp9XcrtZO1ialMOQ2uIkY0K68SSJUfMe8dwBGfM0EHPE+0s
         dK9PvvVayDOEPrL/Oj/kYIAZbGku2VzwECwQEttA2WVMGI1ZIycSslXoPWer/HGlHcQG
         PMpqkQsIrLbg7H3eBbZp+xhQQ1v/Qxnr8LncvJNei29DbftxLnhz3NKeBWidM2uxIyNq
         6+hgLHQG+bcDj03FJBAJJCdVmsoThjJDm7SpQQch31wQTSnpyrU+1BBi1w3A5PorMYRD
         o88Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796262532; x=1796867332;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CLQ4yU763++i0NarMIHhtB7JeeMjLrsKZybPpCMPD/c=;
        b=sh9zGDe9AwuOy79yZOaZRxERT0q1Yf0JM3tZwyADLHmCa/3CVj3Yee9Szq6wyqaXAI
         +tGYjADHAI6QqlIUt9XyHRH+hNb+YEGhV9D2f4DSw7BvMgZFLi3AON93APdQnRry0MyO
         bGOVDsSIv6qjVY6Ds4V3v8CXQ73vK0kohQGy6LdALPMeX1WZtzzZaAAPbtrZZMyjGhl7
         FVltp1IpjgkGIrWx5nw1Z//KhVV6UK9aqKqX/hMgVXdFwybJMZlZt6dBhqeYGDWXSqCl
         XgZk+b29O49F3Rvgu8kSnciHNugS9LweD+l3hjxVLLO4xMYnUTWqGiW7fR2ZsxzPyroV
         UQuA==
X-Gm-Message-State: APuU4Z+UctItMrdTijRIREd0aaYLNT7wjX9TFaLsUn1Cu7cBaaiLJU6L
	GFqAQ9r/Imj1bU/gWfgOBm3f+nbBKN5y1Ls5FTkDxy0Hcar1C988tATBWhGkgg==
X-Gm-Gg: AZFdTZedx2zKCsOqes3pV7Z44eUwOBMhTf7WaN3sI5IAGjuVAvNCYERW9VLX6rXmg0Z
	bw+Ry6JObnlK6/L47ObfRTbowfPhMYs3a188WvZ1rGLCBeouAfju/87/smq0HKl4cfTbDIxN+F7
	ahYnPf9SbbiwFU6W1CnHLAOBrHnO+9u/tH0ub6n/lRADWDCuN5Em3m9GbaSfr2iY38hjR+spKPn
	u6+e40vcIYhLgkhmpTaEj01qc/KuZhPMF5AbZn7LD2U5ibS2RHkFHYdxDLJjj6CIv1HDgRWoDZD
	bM7bO/02SmbadpLyoHPURX1zb/SzMOZtnxPQcu4fh5tmO2w8TnSRklNBY5uR0FVuFsfbIX2FI7c
	sylYwsO0GKJ1oQwaA4I2d5mlx/suP4q/5hDB3sPyMdgFRGRPuy9oA1xdmApn3XVJgMhkYmW+HeS
	U91SSjWUNupjVjYVfskpyVM2BpM0zrhTbjOaTjqq9TWYrtKB+FpVyUugUq1RiMQWbyPrZnamYOq
	0ej9WZiOx4+i8/j2M9kgM0yveWPjAIqxoEOTmMFxEElToGMC/9C8DE5bd2Syz2wSINyZ/VaL0Bq
	lRI4TOcBc8Ekdf3b2u1U9WGUNt4CRuTD+fjfD4jtGcAAow+NohXcbcwhvh1mmgnMXkcZ4y4DoGh
	TPwhWqBikT7JaZ1KSEEhD2nX17Mwcjn614JmzBMy1zj+an3oapw1bzO+u8+vNfq/WubEhUHdZKw
	==
X-Received: by 2002:a17:903:22cc:b0:2e9:6333:fbb7 with SMTP id d9443c01a7336-2f03f17ce32mr463837415ad.51.1796262531548;
        Wed, 02 Dec 2026 17:48:51 -0800 (PST)
Received: from coder-ast-ast-dev-ml-0.tail2dda0.ts.net ([153.61.198.240])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03ee84364sm213710005ad.5.2026.12.02.17.48.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 17:48:51 -0800 (PST)
From: Alexei Starovoitov <alexei.starovoitov@gmail.com>
To: bpf@vger.kernel.org
Cc: daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com
Subject: [PATCH bpf-next] bpf: Remove unused fields of struct bpf_map_owner
Date: Thu,  3 Dec 2026 01:48:49 +0000
Message-ID: <20261203014849.2762107-1-alexei.starovoitov@gmail.com>
X-Mailer: git-send-email 2.55.0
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

From: Alexei Starovoitov <ast@kernel.org>

async_cb and has_prologue are for struct bpf_prog_aux. They were added to
struct bpf_map_owner by mistake, nothing reads or writes them.

Signed-off-by: Alexei Starovoitov <ast@kernel.org>
---
 include/linux/bpf.h | 2 --
 1 file changed, 2 deletions(-)

diff --git a/include/linux/bpf.h b/include/linux/bpf.h
index 340d66a523d8..a1bd30e6511b 100644
--- a/include/linux/bpf.h
+++ b/include/linux/bpf.h
@@ -295,8 +295,6 @@ struct bpf_map_owner {
 	enum bpf_prog_type type;
 	bool jited;
 	bool xdp_has_frags;
-	bool async_cb;
-	bool has_prologue;
 	bool sleepable;
 	u64 storage_cookie[MAX_BPF_CGROUP_STORAGE_TYPE];
 	const struct btf_type *attach_func_proto;
-- 
2.55.0

