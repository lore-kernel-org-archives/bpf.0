Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.194
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796112499;
	b=tkV1gmO1UT1EZ41nw0He/ybk+/gfLsORG9dtC0xOXoOcqD0YRiGdrH4xD5dl6L9NoJyv
	 J6EJcl8J8+DXtjOvMdux/hDx0mZMwAKdDgfayA3G4Ized9JzsGbI1sNhK8g/pDKWbDdgt
	 +WdM+txMOGd0KbkYGFO1ei7nMCUSloF5lyohLVK+BcNrbSzHWzclnGmJsrXWAP7dTNJGo
	 AP2SGy2MsoXwn+pClJpeb98evDrR9H5DV7vrT5CiXzcO672/ohoc5ozo2+PBipLyodZP1
	 ++OiMBZb6Vl4CacNo6wtjfMf/W2EyDvNhf/9KL2FgIBulCccCEyd64MPKa2IkmS8Y3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796112499;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=gPMCzbY0hIu1dWm17rqm/SfRqKLdpkkykwPeqsxdC4E=;
	b=cP/LSnWNCLCeg96TAhQpmPS9B7Ht2ZigGAGf0ChARDZ/QSbvhNszaAasJmbmLzq5t6yZ
	 oQgKyDEbSj9TJ04pA7CODYXUP4YPzPFfEbpF0e8hPkKCBzeIRfIcSe8iSNgv/FrpKCZtw
	 xyalfpx6CpkTXfa5BoDvbUZzfbb9xEvchrf2jAxYAa8XvxHyImvVOq2K6WREBsbVYZRo3
	 O7Y0B7xctU3mZVHbgWduwbPgb3ESk0x4SxBEswsBvmQ6eEd/BtzUFCMD+C2gj1HVoqqQk
	 CTdjF8O4BjTyhETMAs6okOxt/3hAvUNUfPk84B8j67eofCDvsUQQcMWr+Fw08aHP26Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=OwdgKvXm;
	arc=none smtp.remote-ip=91.218.175.194
Received: from mta0.migadu.com (out-194.mta0.migadu.com [91.218.175.194])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59929606A320
	for <bpf@vger.kernel.org>; Tue,  1 Dec 2026 08:08:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59929606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=OwdgKvXm
X-Envelope-To: bpf@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=a9a6UwrNiATbVoeiPiwE3Gg0Enu8CZH+aj7a2kcysLE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796112496; v=1; x=1796717296;
 b=OwdgKvXmVGNsrja7KzY2TJ+8ziqizwpN0HkNY6Z4FngO2zOR7HgiMGwgJhM2SaCgXW1mMzbU
 Xq3ENNcjdl9jtX7pg61/iD10HoAwjktoTZwZ7+79y9h5pzg8/nCvUO9W/zhPP7BbounY4tKUXmQ
 JzWs0OrFgiTOCeQyxM9BIxNQ=
X-Envelope-To: bpf@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 8d186b89f7793da5;
	Tue, 01 Dec 2026 08:08:16 +0000
X-Mizu-Trace-ID: 8d186b89f7793da5
X-Migadu-Flow: FLOW_OUT
From: George Guo <dongtai.guo@linux.dev>
To: yangtiezhu@loongson.cn
Cc: sashiko-reviews@lists.linux.dev,
	chenhuacai@kernel.org,
	hengqi.chen@gmail.com,
	loongarch@lists.linux.dev,
	bpf@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 2/5] LoongArch: BPF: Add support for exceptions
Date: Tue,  1 Dec 2026 00:08:03 -0800
Message-ID: <20261201080803.282502-1-dongtai.guo@linux.dev>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-234712@kernel.org>
References: <sashiko-outbox-234712@kernel.org>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable

On 2026/11/26 03:59, sashiko-bot@kernel.org wrote:=0D
> Do build_prologue() and __build_epilogue() also need to save and restore=
=0D
> LOONGARCH_GPR_S7 and LOONGARCH_GPR_S8 when is_exception_prog is true?=0D
>=0D
> In the LoongArch C ABI, s0 through s8 are callee-saved registers.  JITed =
BPF=0D
> programs normally leave s7 and s8 untouched, and any called C function sa=
ves=0D
> and restores them in its own frame.  When bpf_throw() unwinds the stack,=
=0D
> however, bpf_throw() and its callees never run their epilogues; the excep=
tion=0D
> callback restores only the boundary frame and returns directly to the=0D
> boundary program's caller, leaving s7 and s8 clobbered if any unwound C=0D
> function used them.=0D
=0D
Yes, this is a real issue. The JIT does not save $s7 and $s8 because it=0D
never uses them, but the C functions between the boundary program and=0D
bpf_throw() may use them, and their epilogues never run. So the caller=0D
of the boundary program can get $s7 and $s8 back clobbered.=0D
=0D
Will fix in v4: reserve two more slots below the $s6 slot for the=0D
boundary and callback programs, save $s7 and $s8 there in the prologue=0D
and restore them in the epilogue. The callback reuses the frame of the=0D
boundary program, so its epilogue restores the values saved by the=0D
boundary program.=0D
=0D
Thanks,=0D
George=0D
