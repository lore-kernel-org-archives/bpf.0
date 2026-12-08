Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796700005;
	b=Yucw7jQL8g3MNZI/g2HROOF5gqQUz6QntP4SOxhejuvhLV4IHQLYXI7YQ0IFkPOcoqTu
	 Ny50nPVJ/doej6BI6aG6ehauq79hVTFkg8BuBXnkX/r3Ls26au0PmDIMlk3+GTO+phmeR
	 zmHAC4g5AZbSOGJWHY7gxmbZ2uyIEGQf6xdFdJi/+7oDt+t9H12YQ979M5HhDMzWhY5Pk
	 C9gJxpYIKfWAhILq3SwOFXpmQ6na7T3Lco9u+JXIo28PNA0hUvVcIEiq9o+tPJNq44H4h
	 5ePtdxkcMTBV1uRDrSO10S6S3KRi99a3RYxISjEMtHljjgEyKoiHysQmRKwpOyw+GOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796700005;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=VWPZCsv0O/OGizLJtQDj7QiSTfINFX9kKgF5Gm8dWcw=;
	b=T5G26GaxkHrdQqM49sGxPNof+LLygxncqBMVz9uhBd6iiWsTNQD52DA4tOsAKo+k7wWr
	 1xHz8LmsRa24IGRkQGJclak/hb59DIRHESdlHIvTjZoor+8gLBXyEeHnrwHWMNOX1ngCB
	 JDN0KR2/fiVKVkiBSW6ASlYRBcn5zkF7VArePuIyr4eQzI/MomFeb8G71C9C/a7EZgQ6J
	 GumOs22WTrO0XNBeOU3s0Ssetk8rjIDkBqkxU/Qx5BrVUap+KYChE/k07YhuyhpmxfyzQ
	 VupQubqvI5t/Z367BcxkRc4iWuzXmuRfku+Fgb6ZV+00QS3l6ng/WLP/wLco8/TPg6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f5oSbr7a;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8549606A31D;
	Tue,  8 Dec 2026 03:20:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f5oSbr7a
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6598D1F0092B;
	Tue,  8 Dec 2026 03:20:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796700005;
	bh=VWPZCsv0O/OGizLJtQDj7QiSTfINFX9kKgF5Gm8dWcw=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=f5oSbr7awwG0nUXwk4x3bTNO7dTNOSo8fn4fil6JXBlyVC51mEq+jo/rOW8vtOqPm
	 QFe8iI0XeUace0Ar13SYpDzFBuTZJi8cw8V8dJnWOpInsEf3qXvlpGpAFoHGpGX/bf
	 Hvw9UhqrK/iykbdKdPDujKqkSIjyqnauwNbYa0K0g6B3kWYCdUCPMi65Vk/ioLmfff
	 LKzcdAO1NuPxm9Xx8mRWapgZN+JKui+vmn7RzIXqzbifz8TYvkegGpu4ZqsXC6ryWL
	 IhAKWApzjdBqMy4qosVU7PMq34UkLYltUIYTWMdb7XiRCM5AzU076iDp8a8oIra9RR
	 XKAv56vJpg2aQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 59AC03924A6D;
	Tue,  8 Dec 2026 03:20:05 +0000 (UTC)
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
Subject: Re: [PATCH net v2] tcp: Skip congestion control updates for the same
 instance
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179670000415.439357.10310015883955796781.git-patchwork-notify@kernel.org>
Date: Tue, 08 Dec 2026 03:20:04 +0000
References: <20261204064347.1236840-1-p@1g4.org>
In-Reply-To: <20261204064347.1236840-1-p@1g4.org>
To: Paul Moses <p@1g4.org>
Cc: netdev@vger.kernel.org, bpf@vger.kernel.org, edumazet@kernel.org,
 ncardwell@google.com, kuniyu@google.com, davem@davemloft.net,
 kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 martin.lau@kernel.org, kuifeng@meta.com, ast@kernel.org,
 stable@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Willem de Bruijn <willemb@google.com>:

On Fri, 04 Dec 2026 06:44:11 +0000 you wrote:
> bpf_struct_ops_map_link_update() invokes the subsystem update callback
> even when the link already uses the new map. For TCP congestion control,
> tcp_update_congestion_control() then adds and removes the same list
> entry, which can corrupt tcp_cong_list.
> 
> Return success without changing the list when the old and new
> congestion control ops are identical.
> 
> [...]

Here is the summary with links:
  - [net,v2] tcp: Skip congestion control updates for the same instance
    https://git.kernel.org/netdev/net/c/39920e20d7e3

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


