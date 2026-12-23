Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797987008;
	b=Wz/WXaGzvKHliXu2mW430dKHLHa3bBCXNDppvq+bILRo7oaabNGH/1n25zT3Lnieh54L
	 WmkGjGfYHRIvFP7uA/2H07B1zSiMrrFsHBzPM2QtaOU1eE5F05r2G5Ib47uvWSW3Fi6PW
	 kr/GcLFSacBDh/0LhfhyIWzLdLuyiLXWUGJy8KREXyEi1BF8inD1UTRmMfs2oYKs/yGOC
	 TO7yDPXfrSMyNUU4tk9i4D9ScP8IgF6lOqwq/OBylwz/4gLLfdM0yUe/BkTzdGehCJ6Gu
	 5SsNqGh76qiUkzH/8glK13V53O60fTpnFYUVGI4KPq7Q5cD+hRHk+GUnYRgpTvkkZpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797987008;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=wBYBAy6PVE7EdIkIGAYGbwJ3q2BK4PaCxLUSjdRibqE=;
	b=Tpkay/bo1cL12eAwqHRsf0BrsdPmv193q3XVZNz6ue8zeBemdvvNUm9HIM/EK4QHLLHV
	 rVo91HRMgkDml5ImErz0dltL/+s+xccNPr1eZHOHmfKCAP6l8UY3B7Mp8hklHndoOA5WD
	 tm6LZ+I37YazxRDP/t0QV55BRMlKatghEsu+UjwMLciUz56vp8jnfzsWX+4t2uhMhz7nj
	 j8P6hUVTHaHZr687hLbGxgRQPGkiLkSz9krpoj1xU3ZzOqwLcueBtHqtN5UnoDsmA3b/a
	 Vf+M8C4G4Y46QFXWhZO+x9PlZxRcHqiCwZ5bDds8sBDoubgPZ/8PMVYmR/K0HLIKtnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="nSiwDV/M";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27440606A680;
	Wed, 23 Dec 2026 00:50:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nSiwDV/M
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F31D41F000DA;
	Wed, 23 Dec 2026 00:50:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797987008;
	bh=wBYBAy6PVE7EdIkIGAYGbwJ3q2BK4PaCxLUSjdRibqE=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=nSiwDV/MjL/lObdD6VYB4kE723VzGSq0cz0kLmnJrlbztQLfY3OV79/TUAKHbbtTH
	 JxVLBLcrXxnVuA7CYZDAVQPj1huOs7qD8gQThzG4z88xHizAqjMW6ssD+proI1JJkZ
	 3Ust7bv3fR+VUz/rTdGpfTPtygmMCw5wHxlIVVt783pZKlu0ER8+Ajy+31Ei5TNzm6
	 BQE9xYleEkCX1CDeeRR7uW6PQRa9rsjIBE3mJOwnOEnMyskkSW1Fdm9FG3duhb2195
	 U4qraIRdZCPcEQPmZgSUzY4MEJGm2xGK0VmycgCWrDYLdf2D6QTKcX7I0NRdxMOU52
	 KgXhwM53ZyedQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id E9C6B3808236;
	Wed, 23 Dec 2026 00:50:07 +0000 (UTC)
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
Subject: Re: [PATCH net] xsk: retry a busy packet instead of moving the Tx
 consumer back
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179798700650.1381308.17834008648526341048.git-patchwork-notify@kernel.org>
Date: Wed, 23 Dec 2026 00:50:06 +0000
References: <20261217085459.1251993-1-magnus.karlsson@intel.com>
In-Reply-To: <20261217085459.1251993-1-magnus.karlsson@intel.com>
To: Magnus Karlsson <magnus.karlsson@intel.com>
Cc: netdev@vger.kernel.org, magnus.karlsson@gmail.com,
 maciej.fijalkowski@intel.com, sdf@fomichev.me, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org,
 bjorn@kernel.org, kerneljasonxing@gmail.com, willemb@google.com,
 ast@kernel.org, daniel@iogearbox.net, hawk@kernel.org,
 john.fastabend@gmail.com, tirthendu.sarkar@intel.com, bpf@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Thu, 17 Dec 2026 09:54:57 +0100 you wrote:
> When the driver returns NETDEV_TX_BUSY in copy mode, __xsk_generic_xmit()
> puts the descriptors of the packet back on the Tx ring with
> xskq_cons_cancel_n(), so that user space can retry the send. This
> assumes that none of them has been released to user space yet. For a
> multi-buffer packet that does not hold, as its first descriptors can
> already have been released while the rest were read:
> 
> [...]

Here is the summary with links:
  - [net] xsk: retry a busy packet instead of moving the Tx consumer back
    https://git.kernel.org/netdev/net/c/908c4d1a98e0

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


