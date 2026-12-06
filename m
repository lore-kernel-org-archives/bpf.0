Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796530810;
	b=f8T4NYebvBTOzP+mHd7kvQKA2db6psk+dhQ8U94jjAmb8j/lMgEjIRfKOI9Td30Xlc15
	 ZqcmMDsgfKr6BaWfp6ajMAuLaCUsiLvTa8Ck56VYpdJewdindTm3GlD8LSC32Te3oBJtp
	 wyJiBHDwtEsYpOdlucEUGFktj+KHO/t1t07DaZaP2JRr46zuwsScrWwbCZ4KWRjwFMwPx
	 pz+CrZ4R3iISLHCkOYaBMGPcW1826baxhtOlE867ZIiIGRvwGSJoI+VrcFl86zkHxR2Ck
	 vGUImxobQGoW1ud4dEg6Pzwu2b0gXAZDLGn84qA/7hsMRUXv+M96iRqT/zYSYFJR3RA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796530810;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=NliV3whPBXkO3bGH1N6TbljtP2ep/Wn4QZLAE36D55A=;
	b=LS9nPnVNgbWd/3Gye33ctPq5lhTzgSnUqNRbxYeuCYI45ovPh3eOiePGS73/Yj3vujOJ
	 jTQv35soLRlvKV7syVf5U1j/AvQDVW6x3G7mNCpX/QGFU1SvDqoFsRv0niDAHtkzO0p7i
	 UrVquJlju4EojknWnxeQgAlB7WH+NcP4eJbFlE1vq0ruITSzqXNxH59oAAObD5nsytnGs
	 mtGKuPZVhkmWv0SwIkQa/cCJ/sclvJYqj8oQK+gq73V/aoJMzPpbj5IjhYLGbjYTt301q
	 /CIeAVAuTJDCrk6CrA1mqkSSNCLu80Nn/HhIsoEA1zHPbk6mvlcYiue0VsZI/bp0sKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IT2rk6+4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 529E3606A33A;
	Sun,  6 Dec 2026 04:20:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IT2rk6+4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DC9911F00A07;
	Sun,  6 Dec 2026 04:20:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796530809;
	bh=NliV3whPBXkO3bGH1N6TbljtP2ep/Wn4QZLAE36D55A=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=IT2rk6+4qAooOcZ5lupPa+yR4qxzgcB9M3D9sjkpT1XESqqdv4zW4kil29bXX27pn
	 KosMrux5MtaxB66BiJZ+qy5uUhr6tH9cZDpAMRjRjhTiqo8H4ZbmelqXU4xhYQVTwb
	 aVr2bTOA1lS6iwdun6hw9KE4oYB+sBxp3q9ABKFXyYrt1c9Jv+EVdWlyFf1alMhZRX
	 /I1TcIy24K3IHIuBFX+4uHxy5Bp55Blvm1NQ2gilFgcRZykW3A8/bLkOzIIC9UJF4Z
	 qWeMuJc37Wv/DEGdW94NfJiWXeVHt7WZPia6JWMAMJ1I12U0q75TbggCBYt1vj9kKP
	 +TlEg+kwUfCvg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3B7E3808236;
	Sun,  6 Dec 2026 04:20:09 +0000 (UTC)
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
Subject: Re: [PATCH net-next v3] bonding: check XDP support before enslaving
 changes state
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179653080840.2477196.66618126197108530.git-patchwork-notify@kernel.org>
Date: Sun, 06 Dec 2026 04:20:08 +0000
References: <20261130-bond_xdp_fix-v3-1-49be5fcd9376@kylinos.cn>
In-Reply-To: <20261130-bond_xdp_fix-v3-1-49be5fcd9376@kylinos.cn>
To: Hangbin Liu <hangbin.liu@linux.dev>
Cc: jv@jvosburgh.net, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, ast@kernel.org,
 daniel@iogearbox.net, hawk@kernel.org, john.fastabend@gmail.com,
 sdf@fomichev.me, razor@blackwall.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, bpf@vger.kernel.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Mon, 30 Nov 2026 12:47:09 +0800 you wrote:
> From: Hangbin Liu <liuhangbin@kylinos.cn>
> 
> The XDP capability checks in bond_enslave() - ndo_bpf/ndo_xdp_xmit
> presence and whether the slave already runs an XDP program - run only
> after the slave has been opened, linked and published to the
> datapath. On failure the slave may already be bond->curr_active_slave
> or reachable through bond->slave_cnt and the upper device list, so a
> lot of state has to be undone, and bond_xdp_xmit() can observe the
> slave before its capability was ever verified.
> 
> [...]

Here is the summary with links:
  - [net-next,v3] bonding: check XDP support before enslaving changes state
    https://git.kernel.org/netdev/net-next/c/88aad5958aed

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


