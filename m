Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796245475;
	b=30ZeQqxsIJfOEI00Xww/n3FKgpzL1C16ulNQCJInWXc0wHzIcRn/V9CFAwpp/WNBP1Ac
	 5pN259DpYxjBDLH/IJ/ttpRGsAIeGkmEKobKgILmiVCuLfS21AzzaU501DZx2NBvBr9y6
	 7tucxW+NkHOWi8LsjrVNO2lXFMFDZYCknAHX1VYcSBLCbeP/YPFbHDoOk1ixn0zKrHroO
	 jXoNQL7SsVFKM4aDh3xK/3lUrwt+CDm8eq5Hoz+204fDvWO4faFGgJoj7v7JFLYlSjGkg
	 AkPhlZuKvzZWceZHIZng5dTErt7gwUrWqDdbdd9b8R4v/dw2u0FjuSn/aU6eusDHKcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796245475;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=0yynFEPpgd57Ujfhsqg0BpItbqFTvBs8b3aTDo/3gw0=;
	b=wCyPM7zZp9/jbW6hCyFWqL1TR1oLpIR5bp3BQS6g4nMleGJ4jZJq1r9ABq8wLI/E8PT2
	 YiTr/pzLrPwn80qIB7yOrsuRo7U67Bmu08Evd/JaGn29iDogqT4z1cAgeY0i7UK5d0jbX
	 GB5nzHWv2u1045j5xMpcht1Z4twBI8qLwWZWWJ3toNWamb2iWIjUHw6Bw0tGESjN6ecWg
	 DRSSuSHHvTnCm1EKC7fFJE/QPPqTdY+yTAGmmDs01JAuBuGolHkruVMPXrq4AuDIY1Tbe
	 1mnE6E8IX/hkKEnONc+94PohH8KbsL/Bi2y22bsuoHCgudrkr61EeE7aMyW/UYexrSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--bgardon.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=OnYKk1je;
	arc=none smtp.remote-ip=209.85.167.199
Received: from mail-oi1-f199.google.com (mail-oi1-f199.google.com [209.85.167.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1C3C606A684
	for <bpf@vger.kernel.org>; Wed,  2 Dec 2026 21:04:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1C3C606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--bgardon.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=OnYKk1je
Received: by mail-oi1-f199.google.com with SMTP id 5614622812f47-4b37620eb73so17466848b6e.1
        for <bpf@vger.kernel.org>; Wed, 02 Dec 2026 13:04:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796245474; x=1796850274; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0yynFEPpgd57Ujfhsqg0BpItbqFTvBs8b3aTDo/3gw0=;
        b=OnYKk1je+LfW72k04CFbnIdfauitkgC3AZtdbsmIJyyaidE2mjYkSvvpCtyNrqsCGl
         ONm0PQBRBEkzkakGNcpc1pWKKoQ5IK511AMTBcV4rgd95LMTBX5s3OPxho3AYL6CV9ZO
         399PKWvYfATMexXc1EUs4TMjve1kySuITOdp4lD1ucPTRHkQqwlb6I9WGRatZ4Q7L/Rc
         cphQRoNA2Z3S73njopRCymevui1rx0FpL2iGeqjRnJx8chpU2OZ70yzTFDEr5e7o52Xb
         vSss0LXqidKbUTfG7R/kC9/gWhO/kc5BzrhM26iYdpZcwstzJiwDcB9dnJfojrErKgL/
         T/iA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796245474; x=1796850274;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0yynFEPpgd57Ujfhsqg0BpItbqFTvBs8b3aTDo/3gw0=;
        b=BLBE8tmMAwDP0XMziBFMFYG0C1k+7X5vpCssPKYkMyBaAcVpntEaHLdO5iyeZKyqGt
         wiYVzP9ftgh5Fw0F9EiCF+Jt+5cKmiPEApkvseZE5vkcPABlkz/DqIOC6EeYPFpqq7ke
         NzQTn4T5KV8Y1JMBsS845euzbSQVwqfRz5Mame8PxAjRmTiCeNFsMCDpcSJrkD4RjPKE
         T2akAA0iA722l9B7jFw+zzKuBGNKEVHqL3GqPxYcIrHuKddelepqS45fWTVvfPhAgKzM
         KW2l95Fvjdngh+d8D9uBRlSI7Gfct8bBWEDx2rSuPY4tZVPXk2Ssjod5lqnoCQMdf8Zp
         zQFw==
X-Forwarded-Encrypted: i=1; AL+hErE6dOE1An3137a1X18YGVBOI7j/qGiJJ8/Df+FEPAbkS4SEBSGAxUr3lnUGXifK0CI1nLA=@vger.kernel.org
X-Gm-Message-State: APuU4Z8Zq/lVhWP5blggCCLH05JG++cxZJJjp/z0ShJtxhCXOFA0ituQ
	sTt0wmdT/uw4j0PMoV3jDIREb5f8UTXVr9lvhVDpVmtaxWWN5gOfu6HLpvongX6a+ej+h9SulWb
	gO0salX6QKA==
X-Received: from iouw21.prod.google.com ([2002:a05:6602:355:b0:9c3:a521:d29a])
 (user=bgardon job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6809:22e0:10b0:4e6:db9c:9a7c
 with SMTP id 5614622812f47-57e62ffbb39mr17194557b6e.63.1796245473893; Wed, 02
 Dec 2026 13:04:33 -0800 (PST)
Date: Wed,  2 Dec 2026 13:03:59 -0800
In-Reply-To: <20261202210415.517651-1-bgardon@google.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261202210415.517651-1-bgardon@google.com>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261202210415.517651-10-bgardon@google.com>
Subject: [PATCH bpf-next v4 09/17] selftests/bpf: Enable CONFIG_PSI
From: Ben Gardon <bgardon@google.com>
To: Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Tejun Heo <tj@kernel.org>
Cc: JP Kobryn <jp.kobryn@linux.dev>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	David Rientjes <rientjes@google.com>, Suren Baghdasaryan <surenb@google.com>, Josh Don <joshdon@google.com>, 
	Sweet Tea Dorminy <sweettea-kernel@dorminy.me>, Chuyi Zhou <zhouchuyi@bytedance.com>, 
	Yafang Shao <laoar.shao@gmail.com>, benbwgardon@gmail.com, bpf@vger.kernel.org, 
	linux-mm@kvack.org, cgroups@vger.kernel.org, linux-kernel@vger.kernel.org, 
	JP Kobryn <inwardvessel@gmail.com>, Ben Gardon <bgardon@google.com>, 
	Shuah Khan <shuah@kernel.org>, linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

From: JP Kobryn <inwardvessel@gmail.com>

Include CONFIG_PSI to allow dependent tests to build.

Suggested-by: Song Liu <song@kernel.org>
Signed-off-by: JP Kobryn <inwardvessel@gmail.com>
Signed-off-by: Roman Gushchin <roman.gushchin@linux.dev>
Signed-off-by: Ben Gardon <bgardon@google.com>
---
v3 -> v4:
- Standardized subject prefix.

v3: https://lore.kernel.org/all/20260127024421.494929-17-roman.gushchin@linux.dev/

 tools/testing/selftests/bpf/config | 1 +
 1 file changed, 1 insertion(+)

diff --git a/tools/testing/selftests/bpf/config b/tools/testing/selftests/bpf/config
index ce0db4be4d26..36651bf5533c 100644
--- a/tools/testing/selftests/bpf/config
+++ b/tools/testing/selftests/bpf/config
@@ -121,6 +121,7 @@ CONFIG_IP6_NF_IPTABLES=y
 CONFIG_IP6_NF_FILTER=y
 CONFIG_NF_NAT=y
 CONFIG_PACKET=y
+CONFIG_PSI=y
 CONFIG_RC_CORE=y
 CONFIG_SAMPLES=y
 CONFIG_SAMPLE_LIVEPATCH=m
-- 
2.56.1.911.g883d8bcb20-goog

