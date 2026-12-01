Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796097296;
	b=e37Z9Q12AeYAm53olmXusEr0c0xeN4GFXvd0nkP5e6BOa43MlHmD8/8rPBUtI8RdqhqS
	 Ot3yvO2eAugsok5QhKvTEwxCEi8n+RE7XINP/0TCFS4ZFiqsXmbcUeyf+7cFyI/apEsaV
	 xvyXtlc1odBUTTfzQiTdfTMej1xom0UJXV3KVdYPUg3gocyEtCzRDc1bEMNffctIOdRKL
	 X6zuEntdYo8A8sns+4y/fgWsJC/KcbWHXnC06HNa2YB0LDP67X0sFlhz8c+Fdq30573qT
	 nDlcbuToZKmlGLS3AG+DjFR67axZBbiNUqR7frI/IL5tHO01KM0kDRUB9/e9pLpcwtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796097296;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Subject:From:To:Cc:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=GwCunIRTSIqCr/ZwSP+FGBpXCcKi0Z7ImwYJgcPr8YU=;
	b=eWm8AAs6/DK7PBIoDJZX5NC4qgq0s8BNARRDZ5vVPpSeXw5UcPGcdrKtDSTQRXBBUS9k
	 IughkyQVC6UmDRJl4u6u1Rs9KegQ5l+7+nGKaXZiwdYmLBuY9Evql8ZYGQ9+Xg3kEzo7D
	 260iLsFY7kCHig+b7XUOi+f8ALiJyjYlTtIIYVdzsIvSZ757KU0ALvWmp/JQloaZ2kXMi
	 G1jNBJXCWjUOUrRUMXWqQeR5kchNqQHt58kSgrtlES1yizD+3zEUpctJI+fz6BlPZstzf
	 LAvlt+dgOF7m8JZMP2IH9VjJgFI/ZLyCUbH8NRoCRTd5s1VMesyISTbOWz6Fw4jqdYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vwYCY2Zv;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6B11606A325
	for <bpf@vger.kernel.org>; Tue,  1 Dec 2026 03:54:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6B11606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vwYCY2Zv
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3ae691283ecso5294724a91.0
        for <bpf@vger.kernel.org>; Mon, 30 Nov 2026 19:54:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796097295; x=1796702095; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:cc:to
         :from:subject:message-id:date:content-type:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GwCunIRTSIqCr/ZwSP+FGBpXCcKi0Z7ImwYJgcPr8YU=;
        b=vwYCY2ZviTkfC8rG2GARMGaYmqOCDVLQ6cK6PSkHPyAld+VGT3t0fQuMf97RTCQU6V
         BxXP7OmEQvddUqPKmwYS9S3p4/1Vp+ZhT0M21L1cjG1SCrSawpTFub+p2wtETy+H0DE6
         LILaBcyR44p/mGkTtxMp4v6ZS0UGVuMGaKq1eKrjr8s5M7cqX4XDKFQyFdgRkG9yOQsV
         lTeFWLHm88VEZEWcCPY8x2nV3kKsltdwdLFVvAj5ppxWrp1RSa7mw9xvnBH4uSRpAs5z
         kFnaBhk8qw/mPqvxKmN9CCohkMVZmSN365ksTxkKIrQQinAizjQyvQOVFFJtYMuB+1Yi
         UbZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796097295; x=1796702095;
        h=mime-version:content-transfer-encoding:references:in-reply-to:cc:to
         :from:subject:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GwCunIRTSIqCr/ZwSP+FGBpXCcKi0Z7ImwYJgcPr8YU=;
        b=m1Py4qEjs01Ub4mFronStkMBSO06NvjyzOHR0JJ660Wud2J6H5B4KF+mxcW9vyfGnM
         Twf14yVDRdpEMULUx7I1WHmGuizYkQCJmm1cQB16a6m8pj1XTXFiZem0eJ7TL8iRix5x
         jKzE3zMKhInmYIWAjvfM+y9mGNGI+0s3BAx9RNSuv2n3Xr5rpKe47ylIg5t4k0RCMCOO
         WfFl1mn7NFA6bIMMuNehW+euxMD6iuONEXMes2dsTyoRwlKFZasJAvkaBpzh9s1BCM69
         Ual0aQK5wTsNF9z4nucpHVIm6xFqRepy8AzPBpm4UXD1mpG0tm32rwGoNe977IlxmJ/D
         X0ng==
X-Forwarded-Encrypted: i=1; AL+hErER4IsMVswGKhfcPOEo7SeylvIsH6zRl4foKgzdYqvZiPBV6ySSiFw0QZJh0eE+ukJcayM=@vger.kernel.org
X-Gm-Message-State: APuU4Z/ExbnFpsjwJhxCTJmPPnSS/iTAXq8kEiiyM24m3zkcNZoEIg1N
	zHUGl5uTaYRRmKicKViKEXG5PBn9yKgWLGlFyDozP6fcbzacOIN0gAN+
X-Gm-Gg: AZFdTZfPxWyj3wQ8zPWehHa2vlAgAPx6AeKlC2i+xyrk1ttjC7pKb944/Ey/hJaXkg1
	cq1kLRvpfJi+uuaQYRwbBPASOKtTMcXH6Rja+6eYUse7WVVhDeWI4jLTUCY3Flh/+PI6FV6fhAQ
	0CAcjT8CIGhVy0fxNCk3C2jLBoT4FqITM4p4BbJpg2NdG9bkObnNoMP11BFtd1nJna2aU4KZQb5
	5v21kbYDk37U3TcFPSi9FskQnpTTHBThitiggzGMu54vpT8ai6b5KGrzsnjONOtXNl3yHmHHnrt
	HJzxnBS5ktgJWAXpmqIHdudDK8xDTor/tvGfR4uTVgyEdDTh/vFiJ9M3uE2foranKgCP8RpQuQV
	5K+W8QYtJmhkfJ8qCNrV4LjjCc7cOO/MYf+XJAdZdIYRTd+iS6gGU2SLhrE1U5RBhLwksDJV6Te
	UybscG1CRXaBrU9IhFPNAlbh3Fx0bl+Di8I53ZE0gO9EpmP7RdghT8sm4RsYdgVE33eK4ElUu0Y
	21Gk+Dr+px+O16ZN8X7MSMUy46jO7RJI+Gn71BZGg7OPkTtzz6h2qh201cLNOadX0wlY8VTBc4B
	/g356o8y39ND/J0q3hcc3zakm20w56tXk0A85IJr5XWITcjwRkR/XrZGcCvcJFXRd8rmdNdPlpb
	yNMLkKG9nBEIUdi8mNteWKaaTz55K1JYp9Q==
X-Received: by 2002:a17:90b:2f8c:b0:3ac:9ed8:f301 with SMTP id 98e67ed59e1d1-3b41c93fac6mr24330436a91.30.1796097294811;
        Mon, 30 Nov 2026 19:54:54 -0800 (PST)
Received: from localhost ([153.61.198.247])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b405d639fdsm58481237a91.10.2026.11.30.19.54.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 19:54:54 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Tue, 01 Dec 2026 03:54:54 +0000
Message-Id: <DN93CQ1BUYT4.1FBJXXYBIUJTR@gmail.com>
Subject: Re: [PATCH bpf-next v4 0/6] bpf: Check recursion per task for
 preemptible programs
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: <mikeba@sentinelone.com>, <bpf@vger.kernel.org>, "Daniel Borkmann"
 <daniel@iogearbox.net>, "Andrii Nakryiko" <andrii@kernel.org>
Cc: "Martin KaFai Lau" <martin.lau@linux.dev>, "Eduard Zingerman"
 <eddyz87@gmail.com>, "Kumar Kartikeya Dwivedi" <memxor@gmail.com>, "Song
 Liu" <song@kernel.org>, "Yonghong Song" <yonghong.song@linux.dev>, "Jiri
 Olsa" <jolsa@kernel.org>, "John Fastabend" <john.fastabend@gmail.com>,
 "Emil Tsalapatis" <emil@etsalapatis.com>, "Ihor Solodrai"
 <ihor.solodrai@linux.dev>, "Steven Rostedt" <rostedt@goodmis.org>, "Masami
 Hiramatsu" <mhiramat@kernel.org>, "Mathieu Desnoyers"
 <mathieu.desnoyers@efficios.com>, "JP Kobryn" <jp.kobryn@linux.dev>,
 <linux-trace-kernel@vger.kernel.org>, <linux-kernel@vger.kernel.org>
In-Reply-To: <20261130-bpf-preempt-v2-r2-v4-0-bd28389dfd64@sentinelone.com>
References: <20261130-bpf-preempt-v2-r2-v4-0-bd28389dfd64@sentinelone.com>
Content-Transfer-Encoding: 8bit
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Mon, Nov 30, 2026 at 03:54 AM Mike Bazov via B4 Relay <devnull+mikeba.sentinelone.com@kernel.org> wrote:

> fentry and fexit lose their gain, and trig-rawtp another 3.5%. Should
> the bench programs stop calling the helper?

I would keep it as-is. Can be a follow up if necessary.
