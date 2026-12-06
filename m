Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796527208;
	b=f+vmgfIKlkKXF9BXMQ0PHNKwtSpRgUiHdy3qLZGYjIq+Cyi1yPUmJAFBmn8gFH3vmkv2
	 mctVtuka5ahvVFWlyjpPbdHchguvlgq8kRATaDwBdev29DhES3i//+Zb1Awj/t4sAx063
	 xh4kkL+lCWNRZcnklNncSacuV7ZwU0dfE1VNIwNFsHAgAH6JSO9sLwuVyyt71iP6hTo3H
	 D75fepF9isWld3R04Cmn8ae1DXCFwLk111KI7bQPty7lUpFD2iDA8G9G8SXmDf7tOvsB5
	 dht/Zt7w7EkcxnBhXifqDGthw0mSXZt66KO1wmN3MKz7DloBaOS+bTzDdLdFnq4bTFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796527208;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=snlRL5VN1NjwvrvYCmTc7rxUSCAsndV+O6djf0amC0c=;
	b=k63gYguOxpbOnDg0GfZK2RZvGS8I1EXUqBaBt/SozAG1o1Gss444t4J8yCvwXxTaO+xP
	 Acx1nstmup/9DlYUgkI73F7q2jekvFSfqa0hrHwtv55yRTBkfoNaWATxu/N4cnCnAybgm
	 un0gXI1VHyBVgv98mPlF7zoEzs3ZM+Jfss1CBE4VVx/ZWGr+gWP41QxgCCY+Lew4AfV7x
	 O4eztYc4g0HCzDO/RUdUexg5a5LGXeDXpSu4bcZW3joRhJ5J32n1+mZyqCFBanTBTLAH+
	 trbGMAwpv685xqvYW7t/VpgOLn01KVz0nr2JC19Z7GwfhuOHzuKyfz0bEly9NDryZiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SH+XNXME;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0908B606A33A;
	Sun,  6 Dec 2026 03:20:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SH+XNXME
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F7721F00A12;
	Sun,  6 Dec 2026 03:20:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796527207;
	bh=snlRL5VN1NjwvrvYCmTc7rxUSCAsndV+O6djf0amC0c=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=SH+XNXME9yFifmLn83L1WbB44tUVwq8fY0g5yz+TlrTk1Mkes6Rks9rLbb3ija55D
	 G6ManVP1KoVLFPsVHWSNMAuhpZdp1RFl5RBzuF0ytq5V+2NY0RKDcD+GwyDtsa03GM
	 4CF1cLIdw35HXpUfRrUBdtcvDN+WdwLLiRH7kd30u2MjKDeRaYeTz0VBaZxHJazO3c
	 6HRjW0uKeM4B8C8kvgVGyygjrckEb2e0FDScQiXxPkpR6Tx1WFkrexLX8osBhoXype
	 qVasBj1xYneoTWeNrRFGSG1st2qTCdZdsH5lMDZhSrbk6hBlQSRojoXozCyi4js/6H
	 /50+5CPirDAmA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96C123808236;
	Sun,  6 Dec 2026 03:20:07 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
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
Subject: Re: [PATCH net-next]
 =?utf-8?q?MAINTAINERS=3A_Add_Bj=C3=B6rn_T=C3=B6pel?=
	=?utf-8?q?_as_an_AF=5FXDP_reviewer?=
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179652720615.2462900.8707941262321674903.git-patchwork-notify@kernel.org>
Date: Sun, 06 Dec 2026 03:20:06 +0000
References: <20261201112759.1235165-1-bjorn@kernel.org>
In-Reply-To: <20261201112759.1235165-1-bjorn@kernel.org>
To: =?utf-8?b?QmrDtnJuIFTDtnBlbCA8Ympvcm5Aa2VybmVsLm9yZz4=?=@aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org
Cc: magnus.karlsson@intel.com, maciej.fijalkowski@intel.com,
 netdev@vger.kernel.org, bpf@vger.kernel.org, sdf@fomichev.me

Hello:

This patch was applied to netdev/net.git (main)
by Willem de Bruijn <willemb@google.com>:

On Tue,  1 Dec 2026 12:27:58 +0100 you wrote:
> I'm working on AF_XDP again and can help with patch review.
> List me as a reviewer so I get copied on changes.
> 
> Signed-off-by: Björn Töpel <bjorn@kernel.org>
> ---
>  MAINTAINERS | 1 +
>  1 file changed, 1 insertion(+)
> 
> [...]

Here is the summary with links:
  - [net-next] MAINTAINERS: Add Björn Töpel as an AF_XDP reviewer
    https://git.kernel.org/netdev/net/c/92ccee347c18

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


