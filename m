Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798045407;
	b=BX70Ejxp7AMJncXK7plNW2q0yNNfHB36EJeGA5TzxTyKW5qclrysh4WClXc2uQFXYEAM
	 vC4IF2IUBC978i0arGaytqq/nQd7At7ExsOv/F6d+S9RjvbzkAkgNAoh0vMdFqrewcVWv
	 +/i0deYpQdXXW9oD6aK9YpdouClLmfJ9bGtF9F6vPJfOmitfyvHQG7GOHFfM7fn8paRlb
	 1DeLre1XofRg5GFSLkkV4+vtZ1+Jv3xeWOTV70Odi9ln3nGNIOsDuY77cRSmAonlFxQcB
	 MYjTTbH5VdLvswCeg7FK0Y0RCjokGLBBHvIA8NXnnxiMAJ/MXkl3UtqZ3HuxxfB/5SA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798045407;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Ti0XF0LOmIleTDqYozvubl3yBE8MDKzTJsyswWby+fc=;
	b=GPTDf9VjrdZr0h8z80MVd5gPMbSXif5GkIP53ynKYZP07f2gvMZzgTyI1KctjPsSqOOq
	 Y2blfvdnCmVKzkK/feDD4KzhyPAT+Kbom+kVbqkpVFxom7M/FtTyxrLz9XQ2kUfKcDTTl
	 o+0YJX8RZQp1jz0YsT2YyF/X6HMuEYEpkNeX2CxYEHCxGZ49mkCq6P0S0/It/YBv4LbY5
	 ExbX/8mLy9veoKCH/hNJVHMgJsManbWp5p7EsxL/QKHE4nWgiUHVylGxmkBl0lWHPf7Vy
	 QO9Uamn6cSspVmXYo/TdCXeZ4Z4hfqUISdiPZRvvNWj52BoG+M7oLOAMzvl864JuNbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bvdb6mto;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B51E606A31A
	for <bpf@vger.kernel.org>; Wed, 23 Dec 2026 17:03:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B51E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bvdb6mto
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f7763c26e0so8324765ad.0
        for <bpf@vger.kernel.org>; Wed, 23 Dec 2026 09:03:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798045406; x=1798650206; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ti0XF0LOmIleTDqYozvubl3yBE8MDKzTJsyswWby+fc=;
        b=bvdb6mtonGh1qpmg3W71FN02etq3dFg6/9ahsT9bvaDP4HokUqwpPAshYLYduZhoz0
         RHMYGiYwObWKxLB70E4FVHe+b9e15KVREcy1BhrXdwR97pr5wVynA/siKMUGm4D0GYNz
         0+Nk0xOH2Lt4x0kabeIe3Oo5WlzjP2efXXfKIuDqr9A/IsFx1jkNgh3H8Wbq5pIZET3v
         i8J2HTu+l30pBz62Bd4725RB2PD1s4Y3azJgTpC6ogpaaQ3573JoPhXHicIjAnGYhD4G
         SkElPTaS+zlZdlNjEU6MxYz9xx7MRO9AkcEA+jSS0XabDVUV9J95IMSj5+2Zdw9cGMds
         sc+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798045406; x=1798650206;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ti0XF0LOmIleTDqYozvubl3yBE8MDKzTJsyswWby+fc=;
        b=uxVAJNWbzwqEjz53SQ9ULp2nQhYxHITv9LmYKTTyRXcssdSn0NgruSZmyXr5ERDmXF
         gMHQZUkduBZ3CvF5ahmcrAD4e0yJjdF7wG491peHctxEvRMvmg7Z3ZPSz9SjXL51LmeP
         rkuzpnO+xC8XbiEd7aycbQRn6m8H5vv53HMdFE7xMtdKouvoUHa7sX55FTJSuKllCquo
         vKfI0Yu7emAonyyoxDYIDNeo6Nk9phqWFjd5zbPODLWZb1edNS++8elJvSnXrIBA07NY
         CaXY1pQzN92gvmMz949rU2yz4G5AE2UYw9/sMFH5fNGB1tsY5Bp8Fro4w6EFYqgnw15Z
         M9qg==
X-Gm-Message-State: AB4q+uEEtzCr2Sl0SksHFznUeeyXg4tFLCrFUmo5AI06IkzZfIi6Ocgw
	1zJe1clLt+WCitqdcQuFGC4oemIWBJAgR5gEw8oPWziP8+F3/OdeAlcvJL4Obg==
X-Gm-Gg: AZFdTZcHZkxbcBqkC2V7rJksKQFWtDLDK5WcdbB+eIc9XfryDsKFrauJ2CEhGQIP4D5
	1ZpsQ0aC8mdwp21G/qln222OQKDPbQNyYSaN+qCvuxjBcEWFcTTdSpIJLeWUzknMwBfkDaM2CjM
	f8jMbFfpajhsHyaBlk2vmH/25czLko53KI1KbYW5sIMgRnh36Zc70FX9rENPsOKNi+DDU/etUgD
	2YnPONBY4G+Pv1s+y+RyO0cucMY+MibZA0z/Gm104pe+05nSdPFDyeOFT1nswveO+6sngQ7Vxrt
	dpMpjGsPV/q9DJwXrbxRlB03r7IHmFIYyu7Roby5ssDrexwVYxDwC3tKv70LMADd9yFWWeBKGOq
	tSY0eJK0Fd7n04PtRyKC/PYAaTlxO2euGJ76acUuvGp2XwsX8vEs97w1tP+s7l7uVoSeO4+XavD
	zGivCr4Sd00g4waZre4F7RBrQ1i1F+W4hUIXJqzVeRU3F00rarnhHsoSHTrUF7/gydu1Q3cEGPp
	/o7tTheV/9nQHs2fy4pKrB8/AWT+f3eQQllKeRWZl7+/nIrea+PzTZdg99HPrgv2w+snyIJ1yY2
	vnHLefWwE6Du8vsHCLAMsU97DGtluqCKtIXQj/rem+CHxz3XbYgUcsuzkSmlhplKmglteyHbqt8
	MIbMScb7EAJLfTQcSGOvTwS5TF0iufFtta9TYC1s2z8M7Q3Twok30WlZqce4R+M3ymTLGwXzbLJ
	Y+FaITBegS0LtYeaZZQUwUQXWgi/3lLfermTIn+pqNEg==
X-Received: by 2002:a17:902:f688:b0:2f4:34aa:c07d with SMTP id d9443c01a7336-2f7722e88c6mr56580155ad.16.1798045405837;
        Wed, 23 Dec 2026 09:03:25 -0800 (PST)
Received: from coder-ast-ast-dev-ml-0.tail2dda0.ts.net ([153.61.198.242])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a1a0120sm98246365ad.2.2026.12.23.09.03.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 09:03:25 -0800 (PST)
From: Alexei Starovoitov <alexei.starovoitov@gmail.com>
To: bpf@vger.kernel.org
Cc: sched-ext@lists.linux.dev,
	tj@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	ihor.solodrai@linux.dev,
	jpiecuch@google.com
Subject: [PATCH] selftests/sched_ext: Fix unresolved kfunc in sub_caps_kfunc
Date: Wed, 23 Dec 2026 17:03:23 +0000
Message-ID: <20261223170323.1169784-1-alexei.starovoitov@gmail.com>
X-Mailer: git-send-email 2.55.1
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

sub_caps_kfunc fails:

  kfunc 'scx_bpf_reenqueue_local___v2___compat' is referenced but wasn't resolved
  Expected -EACCES loading fail_reenq_local, got -22

libbpf now selects a kfunc variant by prototype and no longer resolves
foo___v2___compat to foo___v2. The wrappers in compat.bpf.h were updated
to try the ___v2 name first, but this test calls the kfunc directly.

Use the ___v2 name.

Fixes: 222a47a64742 ("libbpf: Resolve kfunc variants by prototype")
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
---
 tools/testing/selftests/sched_ext/sub_caps_kfunc_fail.bpf.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tools/testing/selftests/sched_ext/sub_caps_kfunc_fail.bpf.c b/tools/testing/selftests/sched_ext/sub_caps_kfunc_fail.bpf.c
index c33e030c62df..b091ce7e0289 100644
--- a/tools/testing/selftests/sched_ext/sub_caps_kfunc_fail.bpf.c
+++ b/tools/testing/selftests/sched_ext/sub_caps_kfunc_fail.bpf.c
@@ -74,7 +74,7 @@ SCX_OPS_CID_DEFINE(fail_dsq_reenq_ops,
 void BPF_STRUCT_OPS(fail_reenq_local_cb, const struct scx_cmask *cmask, u64 caps)
 {
 	assoc_arena();
-	scx_bpf_reenqueue_local___v2___compat();
+	scx_bpf_reenqueue_local___v2();
 }
 
 SCX_OPS_CID_DEFINE(fail_reenq_local_ops,

base-commit: 204d9a62039b78714199e4e77b03d07618af1f3e
