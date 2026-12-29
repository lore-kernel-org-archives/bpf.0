Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798577409;
	b=pEIDa3mMVAXIZTKjV8frg+wfh3+DX6PsU7fAD+yz4Y1ZRYOf4lY/u6j0ZYOkPQVmv5/p
	 TDwMmG78332OHzo2Xu64iVttx76Iu2Idli3iH6Z9btcR50ngB/7SkRLa9Xdlg6sd8JPSW
	 zglGVZJb7b8O0AoNJk5/P+Jx6ZwKTkFzNJVWDeEEKV2VMxO8O2wJigJRCQwwaZEESQSfA
	 EPfa1TnJZJPZi8lnM5oPxTas6kilARXCSacYvvgwFpOQlZ+Eh3cKFiSrdpg8px9YlgxNl
	 j8SLW/hSrm1lCfT4S2EBvrGN+zTk/DvCVIrVhdJl15Of5OGmBnJq/3WaFhLT/0XubAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798577409;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=iSre+4ahdNA5DP3ZooITJPNVeT2y3gtwu3O4vNVsUls=;
	b=E1Poa1X6ACCPjwN6tZiOEsTupahAxgvuevgDwqyc0RoS6bQUj8rDL20MZcHHU4t+FTKJ
	 eFvgjSEow0maICv0w6aWmvulhm9hyP+0gW7SXcjcb8ZswRdH9iuPcAmKWPLjBVr2sRjCo
	 4qaQOB0WlR8vmGQcKII8nw7bI5XNG1X2xTBZA5KF302yi7UTXZu970OWEq3tn9Maxm9rq
	 lDsjtUtqZe2orqEy+iMjOpL46Z3FXQwWRUZzCEPufiAVDbT/QRNOL3ybbfvbZLoDOHq/O
	 Fh07EuTCDWHbnOgxYr6thLbBQqJjKNj2Ln+1CBxweXJM66xGEDiUxdjldWJNI0eB/qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RBEjcy22;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0128B606A31F;
	Tue, 29 Dec 2026 20:50:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RBEjcy22
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C50D41F000DA;
	Tue, 29 Dec 2026 20:50:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798577408;
	bh=iSre+4ahdNA5DP3ZooITJPNVeT2y3gtwu3O4vNVsUls=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=RBEjcy22jnJIriyPn9ejuuUpgcou4yj2yXjwIGhiwwB0ClE+J2e497g3HNunpY4uU
	 QsY/icdh+sl2WxkLZidgmDcq2q15fQzK9phXGIwKUg2Fjzf9IcTD2WcKtLUI2VCXAJ
	 irKQLOTARY3V10zBiDbSsAf/2bpVXSml6Sm4dd0i3D8pEpw5dTrdpkzHh0nVZUBBPH
	 A4/K+M05KNwL48ibXsAz20hXbSDtmFpz65qlrZvm79Y4/tkWdE7QtqtLp1A03Ipktg
	 1vAzGcj4Y2c+ecggUEM2bX+jMseEL2rIhOLSGcX4A/GrJM4o17DNuriT58T46JSJNe
	 k/5c0N6EQCngQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id B6D60380820F;
	Tue, 29 Dec 2026 20:50:08 +0000 (UTC)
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
Subject: Re: [PATCH net-next v8 0/3] net: keep the TCP fixed-ID flags on the
 header they describe
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179857740754.3055600.1532059384588519377.git-patchwork-notify@kernel.org>
Date: Tue, 29 Dec 2026 20:50:07 +0000
References: <20261218102241.3268842-1-julius@bairaktaris.de>
In-Reply-To: <20261218102241.3268842-1-julius@bairaktaris.de>
To: Julius Bairaktaris <julius@bairaktaris.de>
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 andrew+netdev@lunn.ch, dsahern@kernel.org, idosch@nvidia.com,
 ncardwell@google.com, kuniyu@google.com, steffen.klassert@secunet.com,
 herbert@gondor.apana.org.au, ecree.xilinx@gmail.com, andy.moreton@amd.com,
 alex.austin@amd.com, linux-net-drivers@amd.com, saeedm@nvidia.com,
 tariqt@nvidia.com, mbloch@nvidia.com, leon@kernel.org,
 linux-rdma@vger.kernel.org, alexei.starovoitov@gmail.com, ast@kernel.org,
 daniel@iogearbox.net, andrii@kernel.org, eddyz87@gmail.com, memxor@gmail.com,
 martin.lau@linux.dev, song@kernel.org, yonghong.song@linux.dev,
 jolsa@kernel.org, emil@etsalapatis.com, ihor.solodrai@linux.dev,
 john.fastabend@gmail.com, sdf@fomichev.me, nhudson@akamai.com,
 mboone@akamai.com, ameryhung@gmail.com, izaiahsun@gmail.com,
 zirajs7@gmail.com, corbet@lwn.net, skhan@linuxfoundation.org,
 rdunlap@infradead.org, shuah@kernel.org, bpf@vger.kernel.org,
 ipsec@lists.linux.dev, linux-doc@vger.kernel.org,
 linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org

Hello:

This series was applied to netdev/net.git (main)
by Willem de Bruijn <willemb@google.com>:

On Fri, 18 Dec 2026 11:22:38 +0100 you wrote:
> GRO sets SKB_GSO_TCP_FIXEDID for a TCP packet whose IPv4 IDs do not
> change. Since commit 3271f19bf7b9 ("net: gso: restore ids of outer ip
> headers correctly") the flag describes the outermost header and
> SKB_GSO_TCP_FIXEDID_INNER the inner one, so every path that adds or
> removes a header would have to move the flags. None does, and a TCP
> stream that GRO merged and that crosses a tunnel boundary is segmented
> with the fixed-ID state of the wrong header.
> 
> [...]

Here is the summary with links:
  - [net-next,v8,1/3] xfrm: make the head private before the output path writes to it
    https://git.kernel.org/netdev/net/c/edcc88a1805b
  - [net-next,v8,2/3] net: keep the TCP fixed-ID flags on the header they describe
    https://git.kernel.org/netdev/net/c/2ae9a9d8d17b
  - [net-next,v8,3/3] selftests: net: check TCP IP IDs across tunnels after GRO and GSO
    https://git.kernel.org/netdev/net/c/ca21d9d56d6a

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


