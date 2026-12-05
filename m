Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796442605;
	b=bfTsnHFOput5knOKV7c61hHlcF+oM1q7z+eaG0R5DQOdTOWp9G7554W4GBWe5ERxx9a1
	 KsdTH7/5VPhhjAILwLD5bsY5cbGC9oHGVZsAJ2Oz7NTE7DdNW5qbPaH4Mqm1DnAXJ1Pfd
	 3NdlmQHYadcoudztVXt5CVaY1qP7kVb3lzqN+Fyvt1fVu7HO/MrBzhlxwL4AOqBvy7CPX
	 rR5BA5Av724VI65C25zFdZnHLfjcYBsQzZJa5sEg7rifgMzWQC82P8xZ0KiKaD086aiEe
	 i7nAf6qTP8jzAwOwBBaqOFwB1NYozRCVRhvs9gv3m/HsKDxyOs3cxd8Peh4a5tHfzyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796442605;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=wxRoQELm5l0M8Ye+21kOIoeVRtv+rIiBXlejcQvcExY=;
	b=RAp70aNvzVtd66TjXTtrufH3hI6cuYr4cGhLHCoLTbf7pej+RiQNRh1gwerAKHjZaHnF
	 nYYu7WgFSjYBkHxXx+B2Vx7oiNk8IsleGa52M1293jSOCjl2zJEiK5/WYGxYBIy0OPu+u
	 ZED00XAIiQQE9jOeoK62a7yNY8Q3JisHV4LyxTK694vgXsDFFcz+Hcj4u3SGVCJ/XGKp0
	 CdvvmvK/ABKRX8IPodPco9LVmbMjNxkAQ87TlR/ektN7kXT4bSq9C4Mf8Zui5nlkQ/0dR
	 IzhktHf+w+Dl0xPyC0bvsD3SDao2ILIE6Xn+fKJS3rBvTIcxSvr0R94F3ZEUJV1F6/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="a/ekWKNT";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5F12606A322;
	Sat,  5 Dec 2026 03:50:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a/ekWKNT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2842C1F00936;
	Sat,  5 Dec 2026 03:50:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796442605;
	bh=wxRoQELm5l0M8Ye+21kOIoeVRtv+rIiBXlejcQvcExY=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=a/ekWKNTNd1wioNgmbFsGzYnQXRIIass6c/aEYTp9aqxdyIu39vi5B8VgUO4F5YOI
	 vAqMbrSiFEvGAFYht7aNnWgV1o+2X7Bx3FRfJFOSBE9lOuiZWkd5X5Y6naTzxzyWwt
	 R4GLt7cf1NGcO5OVOrlxyUNHuHbYR43zrRoDIJ3KeNMr+RRAww9KOeZA7FlnEPWMCk
	 E0GJwnxse9vdtq+VmottVO/BVenwbetTDFbLfWRo3AzYNqNaDpKBnA5IXtvlEZcFdf
	 +KR8BOjQueoA3B11qnTjZdE7DSk5L+TiZBzw//u2WRz8+5hwip+9tgUsWcOVhmaofx
	 z4OY0Z+FQ2QVw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1CA863809A12;
	Sat,  5 Dec 2026 03:50:05 +0000 (UTC)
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
Subject: Re: [PATCH bpf] bpf: Fix stale skb->csum in bpf_redirect_neigh()
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179644260383.2040239.16333578330161575272.git-patchwork-notify@kernel.org>
Date: Sat, 05 Dec 2026 03:50:03 +0000
References: <20261204102812.36739-1-jiayuan.chen@linux.dev>
In-Reply-To: <20261204102812.36739-1-jiayuan.chen@linux.dev>
To: Jiayuan Chen <jiayuan.chen@linux.dev>
Cc: bpf@vger.kernel.org, nathan.malo@ovhcloud.com, ast@kernel.org,
 daniel@iogearbox.net, andrii@kernel.org, eddyz87@gmail.com, memxor@gmail.com,
 martin.lau@linux.dev, song@kernel.org, yonghong.song@linux.dev,
 jolsa@kernel.org, emil@etsalapatis.com, ihor.solodrai@linux.dev,
 john.fastabend@gmail.com, sdf@fomichev.me, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, dsahern@gmail.com, netdev@vger.kernel.org

Hello:

This patch was applied to bpf/bpf.git (master)
by Alexei Starovoitov <ast@kernel.org>:

On Fri,  4 Dec 2026 18:28:11 +0800 you wrote:
> Nathan Malo reported a "hw csum failure" splat on a veth peer when a
> tc ingress program redirects packets from a NIC with
> bpf_redirect_neigh().
> 
> A CHECKSUM_COMPLETE skb carries the checksum of the whole packet in
> skb->csum, as computed by the NIC. When such a skb is redirected with
> bpf_redirect_neigh() from tc ingress, skb->csum ends up wrong:
> 
> [...]

Here is the summary with links:
  - [bpf] bpf: Fix stale skb->csum in bpf_redirect_neigh()
    https://git.kernel.org/bpf/bpf/c/e52523bdef23

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


