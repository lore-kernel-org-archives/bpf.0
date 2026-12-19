Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797656408;
	b=WnWC4NoUxSOaFralewn89ABWLneifVc+5zJcatSla0i/QGRf/hWiCnQy/4jj7zAL8955
	 27jZbWrThgDQwmh7bgLh+RVlUZtUSbBpmawZHlF/o7+XMrM8ofeCB1eb9OnGB2chxMduh
	 IBAq98d5fQUPfZg+H/ryTWr8I1sSVMZwWJjtvhq+/URqur4Zt05uq8PH57NlIkKKSkia3
	 E9yEm++H9wcFgB8addR8ZDreFpyNdcPBdVYDlM9UueCd3GmeYeqfVc2vdIo0j1f3l4r6w
	 rQKQ9T0+xPAJFUMLI5OdsFlFXX1MNjoKj6gJ6Ph8KyPHIUCsSOFTNh+EX4zj/wgv62g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797656408;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=QRgN52HFuzv2VK+1fHlWvAKcRxlF1yL8thr+dJzGAyw=;
	b=dgTuyknkiUTTnxuSGB6JF3wZuuJ0GBw6UFk4DqrKc0PJpLqoLuVYexx70xwkzwyutgWE
	 ll/XEGYxj4QRSAnRYaKxxTor2LrDWb/BD/7Bc5JAaEqashjnILgIMR0osmsTi37hiwe3p
	 +L81w4gHOvCbYCVaLrp9/217zz00QMTldM9uNqTMVi2xIoSxOezjiIpR0VGIys6rUcVFq
	 oTFrjHwG7I2P9S12v3mGEPQgu7cdqFqBFV1qp96v5TMCnUU4jc5ewDuH2kgGUEH49A1qn
	 J9O2Mqm2SnDCG0TPgRBzdRrSQWH4weX9itbFGxhOV88izjQ49XjJZFQ7M3JaH7Ko2uA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="GIk+Zpw/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B790606A32D
	for <bpf@vger.kernel.org>; Sat, 19 Dec 2026 05:00:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GIk+Zpw/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BE3811F000D9;
	Sat, 19 Dec 2026 05:00:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797656407;
	bh=QRgN52HFuzv2VK+1fHlWvAKcRxlF1yL8thr+dJzGAyw=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=GIk+Zpw/agzpPHCWInsEk45Zib5RBnGeLcAOpSso/RjkZ9z9x+bbvgr3CvLtxyhO0
	 Gz6GuT2OGqalvAtUc0OvDFRpReDty1D7CD5j186iIguAUmiB4xwOyDzt7vid8SWWV9
	 wbDSWKPpx7lQ13qND+70Mf9knyEXwhGkzJk4tcuAgJMDkUALNx29Q86fknuqEQS5Dc
	 wtEWBDDel986tvS4SmrPd0CIlW3LIzZf3y8r0xgi7BiM7WKVs2uXmellm3hp59R0nU
	 qpvJxzrmvR2gBHEZVbxygLn2WF2sobfp6HXrM7LblEtc+WIGDVz5TAe2lMal2DOC/0
	 yPJ/qnQoX5BgA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id ACB0C3930220;
	Sat, 19 Dec 2026 05:00:07 +0000 (UTC)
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
Subject: Re: [PATCH bpf-next v2] bpf, lsm: Mark nullable hook arguments in BTF
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179765640626.2150682.13830949174837807587.git-patchwork-notify@kernel.org>
Date: Sat, 19 Dec 2026 05:00:06 +0000
References: <20261218105020.1436821-1-m202672221@hust.edu.cn>
In-Reply-To: <20261218105020.1436821-1-m202672221@hust.edu.cn>
To: Quan Sun <m202672221@hust.edu.cn>
Cc: bpf@vger.kernel.org, ast@kernel.org, daniel@iogearbox.net,
 andrii@kernel.org, eddyz87@gmail.com, kpsingh@kernel.org, matt@bobrowski.net,
 shuah@kernel.org

Hello:

This patch was applied to bpf/bpf-next.git (master)
by Alexei Starovoitov <ast@kernel.org>:

On Fri, 18 Dec 2026 18:50:20 +0800 you wrote:
> Several LSM hooks accept NULL arguments that BPF programs see as
> non-null pointers. For example, the IPC control hooks receive no
> kern_ipc_perm for informational commands. The verifier therefore
> allows programs to access fields without checking the pointer first.
> 
> Override the weak BPF LSM stubs with the matching default return
> values and mark optional arguments with __nullable. Cover the IPC
> hooks together with the other hooks identified in review, including
> task_kill and socket_getpeersec_dgram.
> 
> [...]

Here is the summary with links:
  - [bpf-next,v2] bpf, lsm: Mark nullable hook arguments in BTF
    https://git.kernel.org/bpf/bpf-next/c/4b851c6ae2a9

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


