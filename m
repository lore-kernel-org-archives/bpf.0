Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795930713;
	b=j2E1aGoTvKQiA5H9ZuhlsUrL2ZtCYa1sRa2RQOMUl3xiiQFWCVGZFFsjUELqRi1X9lNb
	 dyaVLc1p4SoPjHJRN/KmMvaxAQvTtDvNd/BHomMtboHJrQ+haFXeJhPRL8+fx1uNrZMlr
	 Dcw8OlFZbFgxBDI4yoZg8DuRWmDujnzfliOG83SB868HevVxELTZUchdthQusFcVsPh+a
	 AQkfth7thaysrFhU7vc6m4Y5UmK5pkaYGVGsBPXDP2KTT0ljZGgy9XnRxlW5GRKSqmaFC
	 Qdd7PJH3PKMFnOgISW+rKWoa2XswI/pbxQG+9zX1skzPli+AeBk3GlHPFZFvrTyTE2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795930713;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=zcwTnVts/X5PyCCR2Vmw6pDhMedjGP0JI/o/WZVuxp0=;
	b=QUtQ0YT5Zz3HKGmvG7GqN9YNQZBmk9WNsLFDFBHH5DpDWDXHuzTL9P0kAsBWC73bfwUa
	 Fv4zYyorGxNTOOwJMAiwTc2VuNUGLr1yI2sEzfd9Kg+UoDWYgV+M490/j5JaUxIqB3XzE
	 ordnkz7vtHkHl5DiMuWG0Xq5P7u+sTlx/YIwBhOAV72wg67Kk4Vd44k2hsOAMm4xK2WkB
	 idTSpzmOgrE0o/OY7EMAGTWMRGHUkdnbJTwp/VmxCHyg2Y5jt9cHMl+DUbJfSLLcaRhJC
	 EgjNCpZk62/Hyo+9QH8tX6skObWQlGPs7/t/skiKYY1CGcUp5V0sFBH7Id7i84tM4eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b="qb/xt62/";
	arc=none smtp.remote-ip=74.125.224.52
Received: from mail-yx1-f52.google.com (mail-yx1-f52.google.com [74.125.224.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4453606A32C
	for <bpf@vger.kernel.org>; Sun, 29 Nov 2026 05:38:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4453606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=qb/xt62/
Received: by mail-yx1-f52.google.com with SMTP id 956f58d0204a3-67db6d4054eso10106862d50.1
        for <bpf@vger.kernel.org>; Sat, 28 Nov 2026 21:38:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1795930712; x=1796535512; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=zcwTnVts/X5PyCCR2Vmw6pDhMedjGP0JI/o/WZVuxp0=;
        b=qb/xt62/LGkYtIcQIIL5vnWj5r4sonDK4usDdjZ8Kdzl7lp9mYjomfMEXXUDW526m3
         8x4RibidFMergjEUwhqeSkILVOX9R6avBb5FvFaWgJkKWkwnMvPGSytIaAKNFiS9ULtG
         YaK6tQVkIS/RVc+hTrI9cVHgiTPOHZWPBvuC0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795930712; x=1796535512;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zcwTnVts/X5PyCCR2Vmw6pDhMedjGP0JI/o/WZVuxp0=;
        b=1OPcEH5aP2p7mSTIoMRKio7xaztw+mbxODgv1yKL69ZBp6Cg6iRITyg18IGo1lakoR
         DKKuYtTPkWYLtUZpmmZYbNUquJ5/c9iUGFxU42uFqwdwSxVjk9bsaWcBTqbBpym7VM7+
         nsMxd8SwOA31J+YtNRtIVhUZUKbxYNUKnvScn/r5QLoYpbEk68MvHCs8Xa9ub5zcyq0E
         WEQ7YGLBXIIV6sVufnX6pp65PaxTUN6ZhpvbKwDABYAE43681nDl4HP/3PzRgk8yya9X
         UcO2Hr5GkXidfFIlh3isV0qXl5WobKbYnDOY2m5LUzkehzIwMLkxcdasVbwdfMeD62lx
         DsPw==
X-Forwarded-Encrypted: i=1; AL+hErF3I11BKy0Ob/mYSWSyEItVY7uslH/DEvYONQIfYnclt1CIC/CL0X8SIwYDln5zwTAUO20=@vger.kernel.org
X-Gm-Message-State: APuU4Z+xX2p1hkJt8RgnhkEeUi5Owtc/bdMAlbUghUbQrOCjj54nER7/
	pHvIdw94BkpxGUq6oVMVqEAre8L9KBGbwt3mvosfl8bptr7Gkv75+8h8iNtFMRgIWKQ=
X-Gm-Gg: AZFdTZfMyMlvgRRp3BkawvXLTMthkQne7zozAn+e8kmrqHsthrreZAdGI3jaa6y1lmO
	EoSzRRdMraZmpCB+068oLwoGRdcObmiyYcIiZVA0CuT9RN3ADZHJzygfQJnZzVdsaMc2DAfSAlN
	S4moRXLXxUON2U/kLUil+OH7j+VWhvEuajFEnNvrNGL3jxpo+DwSMcBdluI7PyiKAO2r20Xp1WM
	JdPrUO1cLM7wBTwVurSFavFl+g32XoOOBZwhPg5BfhuviERyo0tTBzgbDYI0SLyhPIUvEao3dyP
	X18GcJaeYNb3oq9/yqRpsxv8D4+7Ddbty3LDro6MdQzCvjEHBXSFBGZgij4AxnwnVQcepw5e0+q
	L19gJLVffKDMKBgwbV2wHveP4hbqxA3zeb00avH5/BlhYYtFvTQ4kjrHwtutHP6MgTtbVQkS1Pf
	inCf6ph4Z/76gQUQRilonAw2if/O2PUdCDdCDGTIpXh0X1llfgpXzj0FivTHSH4ltvoyGTL/WUW
	XU7DlrdtNzNIvWHexd1fi22SW0n3bxuvZnINgIUcpbm269Bad+KZFsPAF8+QU0xs3Qm1PovVb+s
	WzxTKbKg1NVtC66KqJUcpiMKJwmoKKFlnUK54ez+gWdKh0vrJMgX0nRSJe7aW4j9MDTcgKpkjyH
	vtZLway8NHemqik0y/BWqajDsfKlqZedFbWjW76Y1YUp/tE1hL1Rlxs/bcm6pk7+vAahTsm1Wqe
	x7eO0C1hPI+ur07iSiTY8tpbNGz1LMZ9upM8791CLBw/7l9xJsl6tTPisZ1uCkH+ohFsCmnIdMw
	cA2994ta4xSw5xHVxHk/pY=
X-Received: by 2002:a05:690c:620b:b0:8b4:c2c4:c5f4 with SMTP id 00721157ae682-8b5205537camr111111547b3.67.1795930711815;
        Sat, 28 Nov 2026 21:38:31 -0800 (PST)
Received: from [172.20.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b52030ff10sm111104947b3.33.2026.11.28.21.38.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 21:38:30 -0800 (PST)
Date: Sat, 28 Nov 2026 21:38:27 -0800
Message-ID: <6058cc3be190392debbc8402ea8479528eb75599.1795930577.git.chris@chrisdown.name>
In-Reply-To: <cover.1795930577.git.chris@chrisdown.name>
References: <cover.1795930577.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v2 3/3] bpf: Describe cgroup_iter's fdinfo path for paths
 which don't fit
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
    Tejun Heo <tj@kernel.org>
Cc: Johannes Weiner <hannes@cmpxchg.org>,
    =?utf-8?q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>,
    Serge Hallyn <serge.hallyn@ubuntu.com>,
    Ingo Molnar <mingo@redhat.com>,
    Peter Zijlstra <peterz@infradead.org>,
    Juri Lelli <juri.lelli@redhat.com>,
    Vincent Guittot <vincent.guittot@linaro.org>,
    Dietmar Eggemann <dietmar.eggemann@arm.com>,
    Steven Rostedt <rostedt@goodmis.org>,
    Ben Segall <bsegall@google.com>,
    Mel Gorman <mgorman@suse.de>,
    Valentin Schneider <vschneid@redhat.com>,
    K Prateek Nayak <kprateek.nayak@amd.com>,
    Yonghong Song <yonghong.song@linux.dev>,
    Alexei Starovoitov <ast@kernel.org>,
    Daniel Borkmann <daniel@iogearbox.net>,
    Andrii Nakryiko <andrii@kernel.org>,
    Eduard Zingerman <eddyz87@gmail.com>,
    Kumar Kartikeya Dwivedi <memxor@gmail.com>,
    driver-core@lists.linux.dev,
    cgroups@vger.kernel.org,
    bpf@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    kernel-team@meta.com
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

bpf_iter_cgroup_show_fdinfo() says that if cgroup_path_ns() fails, buf
is an empty string and nothing is printed. That isn't the case for a
path which doesn't fit in PATH_MAX: cgroup_path_ns() now returns -E2BIG
with the end of the path in buf, and fdinfo prints that.

The end of the path is still useful to show, so let's update the comment
to say so rather than change what is printed.

Signed-off-by: Chris Down <chris@chrisdown.name>
---
 kernel/bpf/cgroup_iter.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/kernel/bpf/cgroup_iter.c b/kernel/bpf/cgroup_iter.c
index fd51fe3d92cc..12e702e421aa 100644
--- a/kernel/bpf/cgroup_iter.c
+++ b/kernel/bpf/cgroup_iter.c
@@ -251,7 +251,8 @@ static void bpf_iter_cgroup_show_fdinfo(const struct bpf_iter_aux_info *aux,
 	}
 
 	/* If cgroup_path_ns() fails, buf will be an empty string, cgroup_path
-	 * will print nothing.
+	 * will print nothing. The exception is a path which doesn't fit, where
+	 * buf holds as much of the end of the path as fits.
 	 *
 	 * Path is in the calling process's cgroup namespace.
 	 */
-- 
2.56.1

