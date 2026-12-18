Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797610807;
	b=Au5K3R8NjAnZHAKkW5z2u4cgZG9iNCuR25LaIYgKE6lMoWRPEfNBCWH2MU+PcJF7U8jW
	 UqqDT5vOKIz7lZh+0BHb/w1Y7FXP8o9Y+OvgXa7NiGERDXc1NEEQuUHNnwmbYIaL1u7Nr
	 9dHaUwsfywCXo9GG0mKXO8rNgwXlgJbdyXfoLU6m1FzvdmqoY7Us1Q/JFdQHoGe2jiZdS
	 uHIfKKr9fx3nbQU8s0r9DSrWWDuJ+Sk0I45chST8vRp2eCfxbwHyEUEI0qHrJe35CUI+G
	 31EpFJna90BVYkkySRgfr1ywdKgNL3QwlZHPFPl8T9FBUyKc6q+7CVV9877ibUXSyKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797610807;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=tBjgPzAgolAvgNyO+1oZ+hYkoIieDzt3Gi0P5isu42c=;
	b=n73WmQVNMmonVO2FxcjPpVMF6A4p03idg3TrOz6UlnTcdwPldQygpR/wICGr8UI5Ej4I
	 ioxxY013PrYXBOa1US6v32CkiqKcVDldrJRrC6cOmymxwXHTHev+1d6Sb6qXesYYLts3k
	 cCuKtwQalpaZ8018xXLFLtMA7LHZzZrIAsG72uvaPgYJV01k9mvPUqNpZ+gfk7H71fHlW
	 fRSH0vyoRV6Scpl7TheRUVFxFPNdjUE4Ap1e4Cnx729u+QjKE6g+LSfiU+FNSt97gWk4U
	 ciA9WM4CbjkPGwgBNvKVg7UtpxRLHgKV6Dn9q68YYqmAZT+4lrYNaIci7QsycZ/jBVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EpyuzqU7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE0C6606A334;
	Fri, 18 Dec 2026 16:20:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EpyuzqU7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B65B31F000DB;
	Fri, 18 Dec 2026 16:20:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797610807;
	bh=tBjgPzAgolAvgNyO+1oZ+hYkoIieDzt3Gi0P5isu42c=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=EpyuzqU7Rs7lmGPDDNbq7Az+1Yr4yyH5kKwYKyqqQkOcoXfzkiSUSrfQXkPMYEMCi
	 N1jLlpEHNnc9PUqyLAXewQJpJ8jZVNwQf6fRB8iG6pzVjn0x++pNeltv3mRW1H9ecV
	 /NuSncLuZzlSWC/WcNv0NooXpS0YYUJAYrAhe9aUHQPsEkKhAZAzR1tDxSfwqM+D4G
	 MvRh+r8h/1XUOMJd8xOik/bfO635Q4aY3WjdmdCs1Z1Qq1lQ2MXJaFaTXNdzG6M/sW
	 X35vFXOxbUCPh7OyGCjXL0S/bIVtVfvHqCM4QLHF8vblB4gn+gk/tjMf7m37nxmupc
	 g8fIUhNkqRk/g==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id ACD31392ECDB;
	Fri, 18 Dec 2026 16:20:07 +0000 (UTC)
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
Subject: Re: [PATCH bpf-next 0/8] samples/bpf: drop many kprobe-based samples
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179761080649.1314114.6444018424363245028.git-patchwork-notify@kernel.org>
Date: Fri, 18 Dec 2026 16:20:06 +0000
References: <20261217-drop_kprobe_samples-v1-0-561ac9b1a3b9@bootlin.com>
In-Reply-To: <20261217-drop_kprobe_samples-v1-0-561ac9b1a3b9@bootlin.com>
To: =?utf-8?q?Alexis_Lothor=C3=A9_=3Calexis=2Elothore=40bootlin=2Ecom=3E?=@aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org
Cc: ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org,
 eddyz87@gmail.com, memxor@gmail.com, martin.lau@linux.dev, song@kernel.org,
 yonghong.song@linux.dev, jolsa@kernel.org, emil@etsalapatis.com,
 ihor.solodrai@linux.dev, rongtao@cestc.cn, danieltimlee@gmail.com,
 ebpf@linuxfoundation.org, bastien.curutchet@bootlin.com,
 thomas.petazzoni@bootlin.com, bpf@vger.kernel.org,
 linux-kernel@vger.kernel.org

Hello:

This series was applied to bpf/bpf-next.git (master)
by Alexei Starovoitov <ast@kernel.org>:

On Thu, 17 Dec 2026 16:17:22 +0100 you wrote:
> Hello,
> this series continues the migration/cleanup effort in the samples/bpf
> directory, aiming to eventually get rid of it once everything is
> properly covered in tools/testing/selftests/bpf. This series drops basic
> tracing samples based on kprobes, as they are already quite extensively
> covered by selftests.
> 
> [...]

Here is the summary with links:
  - [bpf-next,1/8] samples/bpf: remove already dropped tests from gitignore
    https://git.kernel.org/bpf/bpf-next/c/cb0b19038db8
  - [bpf-next,2/8] samples/bpf: drop the trace_output sample
    https://git.kernel.org/bpf/bpf-next/c/39d397c66e6e
  - [bpf-next,3/8] samples/bpf: drop the tracex1 sample
    https://git.kernel.org/bpf/bpf-next/c/4af06e984b30
  - [bpf-next,4/8] samples/bpf: drop the tracex3 sample
    https://git.kernel.org/bpf/bpf-next/c/2be84864de80
  - [bpf-next,5/8] samples/bpf: drop the tracex4 sample
    https://git.kernel.org/bpf/bpf-next/c/0cf243f05130
  - [bpf-next,6/8] samples/bpf: drop the tracex5 sample
    https://git.kernel.org/bpf/bpf-next/c/c841b1aeaf2f
  - [bpf-next,7/8] samples/bpf: drop the offwaketime sample
    https://git.kernel.org/bpf/bpf-next/c/1cc0b4430c27
  - [bpf-next,8/8] samples/bpf: drop the lathist sample
    https://git.kernel.org/bpf/bpf-next/c/0324db04a890

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


