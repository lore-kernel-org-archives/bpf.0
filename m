Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796493416;
	b=F8/Bnz1Fz+RhMnTnsyEY4gPO6FEwOne9/WEz4LNHzlhEQ9jY3KTzPzOObw0nA3imdiUZ
	 9xii4XOVHo2tXMS4uBDkVVM+XN0pXoSDsL7rnB+hq/V94Y7IE84wCeuUjrxoFIBaoE0ov
	 /wwkJOnZYXmDA1mfG9cBxUEuCqN44WDrwehd5ogqusoLmQZc8h303PvdkHfcHS7Zi1j9K
	 ISmh1NCnT+B+mh8E9DSprn/LxwGGrCUOxiZHjGeXBEM9LxjxJzKdQzxdRlk+nMIHgE57r
	 IzCIJ1HQj7kGfLU+zRh89Q/I7dgC9cRnJmF6alQ6b8hpdvjznB42kFpcQsFzAyADqcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796493416;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	b=nskHDU2scUaAt6Sfj0IENG3/71KW3bCO/ZK1sI1yU1j5lUPYmvGSqj2bDdJnv4amVF2A
	 XBf7M7u7XcbRd4l0OLCA4boMV4+qgzYVqDn+79S8DK8GGa9+rTGmGALM3IS6fIHH9TQ3z
	 CSXVwyC1nxjAWeuBdwAFZKRJHFo1I6nmTnCv6wQNthaZS/w92OMMZ2OjSIp/ISub5LXA8
	 vBC0uLfQA1nUFSWHWQfhaxChg4pFXQ4XJmFvKdRmCzs6o8xv/66qKbE1e6PVK0+Anp4X7
	 kJMfBEqi01Ek8GM2Ez92toy5vYAl9zjihoQS16MivDHJiBzHJ5K8k/hJ4i2uov978fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IwmHLx5k;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2793606A31F;
	Sat,  5 Dec 2026 17:56:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IwmHLx5k
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D6D641F0092B;
	Sat,  5 Dec 2026 17:56:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796493415;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IwmHLx5k0FNE3I9UOoJ3TaPJEaTDfoC0Codm/RuDwDJrLD+7NI74w+LtkQ2akph7b
	 yVdjOcCXpHpGqY7QDt202Da4PXypqi3IvJ+uJkuxsFAWkoTY7hfacBI75TRbK654DR
	 /Mt/w5zgjdvJ2G6omwaWipIVhC3BdaoCsH8dlgllIAB1XYfWvn4GUgwJw9/1mAqDCQ
	 hQiyooKIntxBCoNT1E+k9w7qndZRjg7TmxU0ggJ2sm+ObTYY06QC6xxVtJiAmJ6GBG
	 XQ6uUUkyQaSxG6ECpI8nSu898tvsvtJTRjcP2E8ntkWc4+Il1OxXTdJaCxwWv2vUmS
	 sCYx5q51qRUkw==
From: netdev-bot+sinfo@kernel.org
To: Jamal Hadi Salim <jhs@mojatatu.com>
Cc: netdev@vger.kernel.org, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>,
 Willem de Bruijn <willemb@google.com>, bpf@vger.kernel.org,
 Alexei Starovoitov <ast@kernel.org>, Jiri Pirko <jiri@resnulli.us>,
 Victor Nogueira <victor@mojatatu.com>
Subject: Re: [PATCH net-next v2] net: neighbour: skip the stale dst lookup for
 a redirected skb
Date: Sat, 05 Dec 2026 17:56:54 +0000
Message-ID: <179649341442.3305.5323220470036877508@kernel.org>
In-Reply-To: <CORE-J9UK.v2.r0.20261205124820-1@mojatatu.com>
References: <CORE-J9UK.v2.r0.20261205124820-1@mojatatu.com>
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

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
