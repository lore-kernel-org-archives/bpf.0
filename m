Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796007548;
	b=b/PQ6b+RVfcRygBh1oeAkxC2UWi8MEimXzC/CXVlpLujvv/u2aPHlHuLM0rA6DidnFJ1
	 Owdz82CivbvPMR0dzzTNxNHmR4Xmq9M1atBfVNhcYStnGhw2VwfiBPNjob8MSWvi7EEI6
	 fookgQ6mWKvfix7oa6c7JhHXnOm9mg9cInzqgjEmCGDoFOACA78XO1RBDmzEqvgev8IDp
	 KuSj15nfoDXiyDvl9Hq0U9PHmLq6TqNAXDz1UMHoJp9PP4Hld0w0Tv0kP0BLkAG93AM0h
	 p6i+9M1xO57QdKEwuJNH+SouoST8adlyEHlx7zzCHjI8TzGrgYoxICDiVSLLjO2R7tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796007548;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	b=nAx5gGQsfI4ceym+1nAz7aE5OeUk8FWFsTUq+SjZXPsMbF9B5kaz/1XL4hTh5SOW7VP0
	 3AK4bIFiWUuslsfo/Zl+zaN6kZ2b8yHYvurhP27CV0Lo7/ciGNv98/LLN6STZ6f3uNtIj
	 5cXkAbwJyKjFi7l5SshDbuu0yMRjUSnKEaSRLmhHUjnMB2Fd3NJ+HOAqALfB87Wq72dEs
	 1OnPHoEy4788ORyvt/F/Mq8LLL43foNY7V+8d50e2aESuDyxYtv5MDGSSg9hmNOMetAPa
	 1t6/oScJzTrqFETEbmSjoZ/+xcKQb1gTYTpsTBKx/nP2pBqf4WmMiNv8Mg5hAppCQsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aabO6qX9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36E83606A329;
	Mon, 30 Nov 2026 02:59:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aabO6qX9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5048B1F00896;
	Mon, 30 Nov 2026 02:59:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796007548;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=aabO6qX9AupHrsWrSdjYxJIBBAPYfep9G9YusFBf7TPonRKtAoK8t2gvX9PBE0nyT
	 qYPnnde2P2rwTF1QbC7RmxF2OdcFvmmXhhFO1zztllVf8N+0FAVJWvu1LHKnjECPRh
	 m0XSrSKIgsh7ULoNAvNHUt/mDwHqc7+WYwePAz04O75mafLOdd27IdMCAY+LvZr7oX
	 BG61mUYyla8VNP+fS6I2fCgHTeIv6A8JrPXkDX70IXwhEWy453hLpfbWw2FKK7s2UK
	 w+cdp7g9PEdBIrEDb5/BfgCQiRIxjadtn3daQ0CElozEzxREmyn1h9QK4cEFIIdJ7H
	 Gnw2ml92rFbtA==
From: netdev-bot+sinfo@kernel.org
To: Hu Xinyao <huxinyao@kylinsec.com.cn>
Cc: Magnus Karlsson <magnus.karlsson@intel.com>,
 Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
 Stanislav Fomichev <sdf@fomichev.me>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
 Simon Horman <horms@kernel.org>, netdev@vger.kernel.org, bpf@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: 
 Re: [PATCH] xsk: Fix locked_vm leak on partial pin in xdp_umem_pin_pages()
Date: Mon, 30 Nov 2026 02:59:06 +0000
Message-ID: <179600754683.3305.2206343815196330985@kernel.org>
In-Reply-To: <7E0188A1F2D2B61B+1796007332.199083-1-huxinyao@kylinsec.com.cn>
References: <7E0188A1F2D2B61B+1796007332.199083-1-huxinyao@kylinsec.com.cn>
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

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
