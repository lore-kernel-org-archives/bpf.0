Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797668700;
	b=gdnYVGwv8rEuqdTufpcWbAGHpvfV7IXM5lcwpOOGNydJQ5z4H9xwxRShB92KMwV94akX
	 nfmRPA1Q1RBGzvbg+s/K7kVXtQDMURdLscQ/pUAGHLF9Yq9MdTTxZqR1jYHCJr1jjCDro
	 CYiaeCWI2bZfuDgqptf1P6KWOkGrul8VjtG4x6+KrJfFFIL1zWqjayRRX6XoV3q2xG0rj
	 jwCk7938tbf00TAOaA07WNtavomqesTInap7Dljxd6Dch8tQl4wKDKoer5xzQZJrBpn9p
	 gTwuloRmSpxxAWDf4dfzgI7MphpdlXsfM9khiSYGgoOx+YpzAnDrAit2kDIWGZNLC0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797668700;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	b=fykffPuQB2XSgaP36ArTc+E0diha44tqhf0w7z1rTW2rZm94yXIwwUSkPRJl/BYaElOp
	 csOolAcNCKp5xc5DvEs0Hut+me2c8pD+brZSzfWeLAnWTk7ZrqD0PVOlRDTBX3aUk00Wg
	 qtY/ATeGPir7VUdSrRU+EDpaoLIdktzaZlai4wesfiGlOqSmwO4qM2BJrfyT8Y36b/CYt
	 qWRZ7bS27g4Zm3585RxEiIKnejPPHSfJBcAvNo8U+5VJdII585qQrGk/MDzP816fDGUFR
	 0AfsDbZ3Ni+cQUXAZZTztQ/EhpceCVIbLFcAB/CSDW7y9H/X6RvbzKR4L4cnPAVu5Tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XVJF+bZo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AE4A606A32F;
	Sat, 19 Dec 2026 08:24:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XVJF+bZo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 83A781F000D9;
	Sat, 19 Dec 2026 08:24:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797668699;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XVJF+bZoPlTbIERzSiGz/2XntpavqH86OdMyiB84qYttml8uG2PKJkwcaQZLkD66t
	 4K3dkiySlc0tyFN11z3Z70xoCiPJxtaC0PO3A2rMDhq20VLTRBVHw90FfFuoRyvQOn
	 VgQLdp/pt0qgKrT5lAWhDp2Nk89/KefeBo/yFmQrCUpDbjhImBOagNYlkzoSNrXfCH
	 jfyE6KL4/1IUMEP4HxASybkM2EHdVhTC/zrXZNZYo+Yvpc9Mc3yrT2dI1m42MpBiJp
	 j2yNXUEA0VjZ+rKtFGeij2UWcC3UsqLTJ1WfX5+9tOrEbjA9YOvXnx3EKrP55zyvW+
	 EnnEnpvkQrllg==
From: netdev-bot+sinfo@kernel.org
To: l1za0.sec@gmail.com
Cc: joshwash@google.com, hramamurthy@google.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 ast@kernel.org, daniel@iogearbox.net, hawk@kernel.org,
 john.fastabend@gmail.com, sdf@fomichev.me, jordanrhee@google.com,
 nktgrg@google.com, kees@kernel.org, eddiephillips@google.com,
 maolson@google.com, jeroendb@google.com, willemb@google.com,
 pkaligineedi@google.com, netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 bpf@vger.kernel.org, Yihe Zhang <l1zao@zju.edu.cn>, stable@vger.kernel.org
Subject: Re: [PATCH] gve: free XSK buffer when DQO redirect fails
Date: Sat, 19 Dec 2026 08:24:58 +0000
Message-ID: <179766869808.382735.6722072224640598624@kernel.org>
In-Reply-To: <20261219082030.725312-1-l1za0.sec@gmail.com>
References: <20261219082030.725312-1-l1za0.sec@gmail.com>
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

 - What hardware the change was tested on. For driver fixes please
   mention the device (and if relevant firmware version) used for
   testing, or say that the change was not tested on real hardware.

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
