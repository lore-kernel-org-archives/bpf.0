Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796985154;
	b=WQpUFktfz0rWJ4v2/Yq0+TEgNqe16akXhMXtZVCOg0nfbS7sV4bccfGpdE7Z5BC4C3mr
	 cDLqbF544ftN21lxSP7Z2EXyknZsOxtgwwXC7D0Rj5vK6ah81iHIvofZLuieFNfVt05Jh
	 P4QaK1mexbWYqofSnQzjWwrQ8hbMvA9P8kSZHUQaU1c7nIqcDGfAL9teQBSVCVw/uyU9f
	 I/qV0Zp32rPAIKW2W7+KIwAR/s/r3TdD27rf4JOAoNRSyZCZ4oUMZEEBElqZEBZ8i4L+p
	 FKVLsOIQxONf4LIHf+ogSyV0N73iye7Qt+UGAo31Z5AnZlMScrxFXnJ9yoOnfI2W+uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796985154;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	b=nY95XSCh8Gb75L3wTxw1HCA7s/4M/orOZ/UMy4AnZjHlZYhWEAPV7sg4qJobMUxL8oWN
	 ul8RvNaaLeyGRo2Nd5L5ZmCbvUeenjXrlIPTNFew7n4U7Rgt/PbDrzF5j4KfRpjnGUYvO
	 apx7IdRVxN3VjbMMmMIdayHW9/Bp3tiYvZHj29dLWzF1GtIVt7+1tkf/5fpF2p7Dt6v8M
	 hepdAzJMCicOUxrF6ZnMSDB/gGYqdKh8uJCh4F401KYZVwkVsmA0Ih4G97Ut5HdL4Icxh
	 dij8udO4lvUaxGXJBC/jhabzcWigxrtlOycGO8VqFoFCBzJ1gp7aopvT2B2tjaSU57g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bXj+lUkX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D49D606A31A;
	Fri, 11 Dec 2026 10:32:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bXj+lUkX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1768B1F0093B;
	Fri, 11 Dec 2026 10:32:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796985153;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bXj+lUkXVWsgAgzdytwbCjqd5OagMbQuATg4TwBlhMzcbmoLKtZT1oa4QNCenR1aU
	 2Cq59egFYCDQdmSNmLdgbWdSGqmj0aHRTNW2H+wQz/vk5U5NVzPID6cwlizzBwF0PR
	 4Y7Uw/8weaoq8naMo7h13pxxB3P+S/V3PgWKr8j4ZAVBvMSePL62PqyIJvO0PrgEGA
	 xgogU5DTh4zfUbBpUB8e21j5hIr45bI/qrS+DqCoeYY5y2hCVnfBxG6GXDcxBimCB+
	 1qQMJaSgj0VvsBgeZRB51gbGc2Ic5M6cEpnrzeY2Xkty0KebUvgid2bQfp0zcU6S1I
	 lVYgf1E5PH/2A==
From: netdev-bot+sinfo@kernel.org
To: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Cc: Maxime Chevallier <maxime.chevallier@bootlin.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Maxime Coquelin <mcoquelin.stm32@gmail.com>,
 Alexandre Torgue <alexandre.torgue@foss.st.com>,
 Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>,
 Jesper Dangaard Brouer <hawk@kernel.org>,
 John Fastabend <john.fastabend@gmail.com>,
 Stanislav Fomichev <sdf@fomichev.me>, Jose Abreu <Jose.Abreu@synopsys.com>,
 Ong Boon Leong <boon.leong.ong@intel.com>, Simon Horman <horms@kernel.org>,
 Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>,
 Kumar Kartikeya Dwivedi <memxor@gmail.com>,
 Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>,
 Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>,
 Emil Tsalapatis <emil@etsalapatis.com>,
 Ihor Solodrai <ihor.solodrai@linux.dev>,
 Matthew Gerlach <matthew.gerlach@altera.com>,
 Boon Khai Ng <boon.khai.ng@altera.com>, Russell King <linux@armlinux.org.uk>,
 Willem de Bruijn <willemb@google.com>, netdev@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, bpf@vger.kernel.org,
 Peilin He <he.peilin@zte.com.cn>, Nicolai Buchwitz <nb@tipi-net.de>
Subject: 
 Re: [PATCH net-next v15 0/5] net: stmmac: introduce XDP rx multi-buff support
Date: Fri, 11 Dec 2026 10:32:31 +0000
Message-ID: <179698515162.3307.13704169718840554349@kernel.org>
In-Reply-To: <20261211-stmmac-rx-mb-v15-0-ab1c157583c7@oss.qualcomm.com>
References: <20261211-stmmac-rx-mb-v15-0-ab1c157583c7@oss.qualcomm.com>
Auto-Submitted: auto-generated
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi!

This is an automated message. This series looks like a fix, but its
commit messages seem to be missing some information:

 - How the issue was discovered, e.g. hit in production, hit during
   development, syzbot report, manual code inspection, LLM or static
   analysis tool scan.

 - Whether the issue was actually triggered, or is only theoretical
   (e.g. found by LLM and not proven at runtime). If it was triggered
   please include the symptoms, like the stack trace or kernel messages.

 - What hardware the change was tested on. For driver fixes please
   mention the device (and if relevant firmware version) used for
   testing, or say that the change was not tested on real hardware.

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
