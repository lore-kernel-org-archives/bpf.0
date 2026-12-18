Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797610931;
	b=TGeZzH9zY52kga6gulEuZdu3m586CT1kmDU2PWEtghZR8udqORx1YruhdMExENlb9Gt/
	 fhN8mJoG2+myvMW/0P1QFe38+7TBNyin7u1/kALYoDEp3245ds+Ayx0oUiZ4zeaokqEC0
	 DOVnTufslN0wAxgZx7owFcoswaDiEL4WzbX7OCRdUm00sVIeru5VYxtoPwpZduUiGsP7I
	 uz/V/vVGvmZ/qYr3VtNin6OjPH231tf1+17vbzt1o1p073gXZ5q/Uzbc4tZhDXMiV18mf
	 RqGVWlT9oLsK116644Qo9DOPrEY9mkQRBZEfTcvV5WgerzVSx2IulOpQzZt6wEDmEAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797610931;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Uwqp7Bz8a5D3/B2xkBHbhP2Bh4hQYQFs0RxyAqY1Gn8=;
	b=q9na/Ik6QTAG82K4DGH94gwb3lVT6lcwc20st+ArgoF4GmKQBm3hicUaWMySNjAb3Qah
	 fu38rSLWhwTXqBnkbCaZdsNtfeeWtCy1Rq0G6J5aJtIhV75GjHfG6s/p09+vdD43feZOq
	 FtU5CrNabxsVB0kGvjk5T2mnaE5donrMbXHHolmETexl/mt1FGqg+iv0q9USIfou22QPE
	 PUEp0zl6HPKch1Znf0Enq332E/fbgFKRhy7wMXVELUOsOaCihaFNppQAe5aNqQp1pBTrm
	 kwqj20Ff8ZDGnWC/4a0hb0jRhE6gmHu6BmOh43ChOHhG1l3yvZFjCQjMiezvQptVILQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B1vlKTWE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 226EA606A68A;
	Fri, 18 Dec 2026 16:22:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B1vlKTWE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EB5FD1F000E4;
	Fri, 18 Dec 2026 16:22:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797610931;
	bh=Uwqp7Bz8a5D3/B2xkBHbhP2Bh4hQYQFs0RxyAqY1Gn8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=B1vlKTWE4ykyBn22PYE3CplWDKzgEI01Uz5MksvQTVu4nQjsTLqiImGtXxk0ptIgp
	 YsfDthkr72pbvTfj8o8ReU3mCw1MktByauZCz+nefEMXpdlz7dSck1003PUWuEi+W0
	 /urjE5DfBZuQP5jK/Doqkt7vaedum/KdMAhAf0Hp18m9ehA5su0TJ8NEfA7JjqzHUO
	 Wbb0wtC1a7pXvbo0dzqb3zJIDlHNy+TMecWb5K4pZTCcVC4mq1kuOgcbvsDKxjYkjn
	 NQ0F9QYZfQbxs3d/YIUftWJgaeRiU7+p29aIhsGNfPG37GPUpUGxbD1UR6+7hhwiQr
	 W3Q34+DJ8xhUw==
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
 Re: [PATCH net-next v16 0/5] net: stmmac: introduce XDP rx multi-buff support
Date: Fri, 18 Dec 2026 16:22:08 +0000
Message-ID: <179761092846.382735.9681343076371487738@kernel.org>
In-Reply-To: <20261218-stmmac-rx-mb-v16-0-7b4c8bcc18c3@oss.qualcomm.com>
References: <20261218-stmmac-rx-mb-v16-0-7b4c8bcc18c3@oss.qualcomm.com>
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
