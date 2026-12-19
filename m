Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797698454;
	b=REA4uoQOPr/nulRt2HwwcD8nqlQ5UuS8BVpDGTRFAi1/qkrbNxye9O0LpE0b5+5iAvw4
	 8D3yGbrc9YGng81ORd5LjYhCsox203NSE1iqFelA4a+30quK3T9izOvCeIA9gJOi0t7jQ
	 zT40vytE3Q5C+WUB7997VTXXCMZ10jNW8ZhX6XhctABFt92+Car0vf+AOTTQODwk9Jb4w
	 Uu4rYvUgSGr58d94zM0CvSFHCDcwB4eNSc7Lz/IFqgsfyMShaSG50Awt4WX3a7wrAPByK
	 TtcziH8TDP5eeC9fRmUpbmRrqOILvzdlcYu4iJeE+GnwbasjGhHKPnN/JjeKjkALa7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797698454;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=MqTt8U9ifLSkmEVIJp6N1R3fcFxWTf9A8qs9VjKdryE=;
	b=kzuXTGhC18hw0sJl/ILW8MR7eSz6Pe6wJqW8fXeOlrlriWfWzF16Kni7zQVvBCCY/xfQ
	 fLsauTPtThWOCGM4oRfvab6zsGlsC57Q5TI9TD5SVnlzHWvbc2sL05+p0OZUvTe0JT558
	 FdWCkWPIkFn70hmuLJH2rhObKV6b/nQnfwI/9bmOgZuFpryIkzkqY0yWjkiZv4S71Pozo
	 YCpXWSXsOUQW5nkrmrHoQPnf2347S1tOy3GIm95Sdlk41TFOSAP3NTRcTtfAiWxgsv9Zk
	 /gjHEzQhxlaIrHgDbPgWOE/Hk6/QJ1hB82i3gWc62Nlr8PU1N6YmmWQ8vGgucThjSbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Np9c01ux;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2D35606A334
	for <bpf@vger.kernel.org>; Sat, 19 Dec 2026 16:40:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Np9c01ux
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B77011F000D9;
	Sat, 19 Dec 2026 16:40:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797698453;
	bh=MqTt8U9ifLSkmEVIJp6N1R3fcFxWTf9A8qs9VjKdryE=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=Np9c01uxttmC78u373CbAlxHhduGaNXY/Z9oeX+zKCahurEdZ69A0NVlLqtKbg5e5
	 NcT7u9zIBx1C5+++dnOheQAuBKOfmMXTjFIXAsOW63Gulv9g8qAmUoIWIh/X456B40
	 V9H1GsCHGD6NTk5lRoMnq+ALZKt3Qn98A+ENkaFW0efhboWqBmTVJjdkTZsOHwbHZc
	 +SdTF6vs5ZlnUA9+FZ9UPPj2svmTBNsO9QhsF3TnB/WMmN0iuheArMcs+TLwlv++aD
	 P+xJAjxzyxiP2QL6R+hsEaKzn5gG17z1sdEjaU7Bt8VmyNNhRdrFaV3uZjJzTHGaBU
	 RkZWP1q/7lcyQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id ACBCF39D0C2D;
	Sat, 19 Dec 2026 16:40:53 +0000 (UTC)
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
Subject: Re: [PATCH net-next v1] bpf: unexport sk_attach_filter() and
 sk_detach_filter()
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179769845227.2390732.426049890564172106.git-patchwork-notify@kernel.org>
Date: Sat, 19 Dec 2026 16:40:52 +0000
References: <20261214023106.57225-1-clementwei90@163.com>
In-Reply-To: <20261214023106.57225-1-clementwei90@163.com>
To: Rongguang Wei <clementwei90@163.com>
Cc: bpf@vger.kernel.org, alexei.starovoitov@gmail.com, andrii@kernel.org,
 daniel@iogearbox.net, john.fastabend@gmail.com, weirongguang@kylinos.cn

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Mon, 14 Dec 2026 10:31:06 +0800 you wrote:
> From: Rongguang Wei <weirongguang@kylinos.cn>
> 
> tun was the only module user of the two helpers. After commit
> 615814dda475 ("tun: keep the socket filter on the device") the only
> callers left are SO_ATTACH_FILTER and SO_DETACH_FILTER in
> net/core/sock.c, which is built in, so the exports are unused.
> 
> [...]

Here is the summary with links:
  - [net-next,v1] bpf: unexport sk_attach_filter() and sk_detach_filter()
    https://git.kernel.org/netdev/net-next/c/317c9a03eff6

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


