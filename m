Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.75
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798896867;
	b=mioxGcCm6YqNgD/uiycAyzu0rWAq28gIt8kGv5iYkpbTyU2Z3ONdZcuppsMpUbVFpZ3c
	 GaZeM2d9bgVf9wANIKxQL/xw0yaFIYXUGzsF90mBe7CtXKys4zU9PpC9ETjSHZYNlLIRE
	 BVDY75pSN3A9YzfZ4dxfOmJ304FkVKlu/aly9RqS95itqw71n5kySE3i/I3dDzp5OMZcw
	 vvHN7S16FkJd6snDwAIqz5490XVP90t8nAiGFASS19/BADa3CS6hPhbYT1qCSS3YKOqYa
	 wV+zipOnn6ymxKF1koyQwir08OSUxdt2BOoBwZYO4DzIRdFeMZxyes2JHdfFdGghGPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798896867;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=zil6RhrcOa7StLUZxBzdmU6VApuzRBcbCSamuTj3PVo=;
	b=YyB3+N6SAiGwA7WekuC9UUQlE3Niezfn5s7WwdtBveKvYPGPCtXpoO7hl0UiiyWg5PBM
	 Rwg/dRV0YzEwEYOKDPU336CqLMGzkeBnLfWNg4TN7UfdQjQJ6TsnhwGM71vJjc0RQyrTs
	 4GWuaG1IB37vNFObE3F7j8ke74G4lyBHid605w2nIpkdH+lyp3Ikt1nCn2xbZ2yYvKZJu
	 MlWlrQKGKoV39WOZO55HIer5k3PvSNU2dvsHNdL2x5aVvedX653ApCIbWR8b9YBiSHxhU
	 KvhFQppM3t+qmZJcwZHt+rhnxU1g4Ozo0/4W2SC7eaFDHH2pzfyyY653CdIACLk/ZPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KbTpG0kW;
	arc=none smtp.remote-ip=74.125.231.75
Received: from mail-oa2-f11.google.com (mail-oa2-f11.google.com [74.125.231.75])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F4E3606A683
	for <bpf@vger.kernel.org>; Sat,  2 Jan 2027 13:34:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F4E3606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KbTpG0kW
Received: by mail-oa2-f11.google.com with SMTP id 586e51a60fabf-462dec1c4c5so4224795fac.0
        for <bpf@vger.kernel.org>; Sat, 02 Jan 2027 05:34:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798896866; x=1799501666; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zil6RhrcOa7StLUZxBzdmU6VApuzRBcbCSamuTj3PVo=;
        b=KbTpG0kWkBqvEo7wuEAPMKSpy/VAWSlucD08OQFTUgHHKHT7RDg8KUKjy0SeXEQYGX
         BFWXyvDjD5eFE6tk8II+7zfXE/rxu9W4Q6Hge08ZfqpKStZoJCgiUICG2/1KGO2mpIBX
         FkxxBsrNvaYhv8Pok2oFAQQTlVWmWnIMxA7hC+CPT83oKnw5VL6PL2Qdq/csqNxxU0YD
         SIfJAf/2T+gcePt8R5WwlojOnMj9Xx6A7kZhSC66q6k518CC9Ir/ti+Lai7yUioAFU5W
         TbC+Txw4lvXNWhS2Nu3Y65UoQujRUHi7BGcyvliS3+evIIv0FR0YluKZfYniQTjbiLZm
         2dhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798896866; x=1799501666;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zil6RhrcOa7StLUZxBzdmU6VApuzRBcbCSamuTj3PVo=;
        b=pS6T71soGJDPyFt0HTq9zKXnu/Yie3HR44xvPSorZRO855qV6pcYRsEnvg9ykSVYJp
         gw8EiNYcWPM0csLf7kQXPXT8OP5GgZT18f3tHKsSuzlOVcSQCOpcdMRphgxcWMNTHa20
         DB5toHYVokuZP50/nDFjGMVUSxR+Ga3A3QUnVtImBL5oegJxfRlXnIsCu8lgp0I3XBRf
         SwOjDTT+8b5alzYWXd26ccE/2dUYaOVa3vLPXWH8rZ4fTpE2zCQxlJzaAdcSN+Ng+PMo
         585qvpO3yZvTVK0QfIiM7MPNBvmHmfuMIssIpSW7woU7UuDXVwpHHOzJzrOP1r+W8O+e
         NthA==
X-Gm-Message-State: AB4q+uFg7QFFcd5CemZazbwep2PuyW3mxqXSWiz7ozHg3tCVt8DN+ile
	hE0SkIKtToLWUiJXqydiloqeGHmm+8Qqw1O7dorEESuUjhKYJ1XqcsYhP4pxygtYQn0=
X-Gm-Gg: AZFdTZc1l4uJvRHQRglEvXFJgDONgPs6UI+3N+MsC/pKKjxjYgUCC2F2eueT6/2UKrx
	qclmizCL4+pQiDsyhRKwM1dgTj4RF6Hh9SVcu1/qG3Wn2eWv7+Tac7RXg4w07jpANDVOM1ItIbO
	dddNm6PaRHEc0JO+k1JhhnTeiEemJ5khwCOC5JumNOry5+UAh6HnINQvd5QrKO9hveQadEDv5yx
	ROfKU/pQ5L3pl1T6kPzOk3zIRtu9/OoJZjbG7joYUnjm4bo/MJggcMHi1XSxPS/O84tgOGV3YEN
	nqR/dGHFUAOsQ+jWk9t9HczmHwHSizFc/VeQfRZuWM1a/PXOZpZWBnDSzb6oD6ny1cnk15hyPHR
	XE7B4HDv8+9jHEg/1omya3fTxeUGMzTpKONkAARJS8kH18U/C9IkilH0/lKCfFjfO1qabzxZzpD
	33yy9BqQFJnnQdnb3NS+YRwLAfMQg3MhspxLKiIw8CPsTqoyiOZBLiXFkG7exSP7wwBLrtTNQJZ
	gJ0lrnJ3CgpsXTray5c2SPLpg1IP5vf15bBaFVd8XJ51jImFka6sHNjXg7MszigCwEtArsf/nOC
	R5PdlOid5a161p+HrxbJfmJtIewVaPx6CQjiB8CAz+HKkxnrhVytKpJ6s4Q95PZPBkP3gkYlr8Y
	UdHAN2NXrsYnqtkdvo4p4AciiYlq5cb1mnNUWFGiksEzhTpFbbWFvwN4Cmw==
X-Received: by 2002:a05:6870:1747:b0:517:4c69:6ff with SMTP id 586e51a60fabf-51a75c630bemr30132270fac.9.1798896865922;
        Sat, 02 Jan 2027 05:34:25 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:42::])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-51b830ac7casm27321296fac.0.2027.01.02.05.34.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 05:34:24 -0800 (PST)
From: Kumar Kartikeya Dwivedi <memxor@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: bpf@vger.kernel.org
Subject: Re: [PATCH bpf-next v3 03/10] bpf, docs: Document the overwrite mode of BPF ring buffer
Date: Sat,  2 Jan 2027 14:34:23 +0100
Message-ID: <20270102133422.801732-23-memxor@gmail.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <sashiko-outbox-293047@kernel.org>
References: <cover.1798645332.git.memxor@gmail.com> <d5f3e12ea52240e90b4cdce56262419c6851a6ae.1798645332.git.memxor@gmail.com> <sashiko-outbox-293047@kernel.org>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Wed Dec 30, 2026 at 5:12 PM CET, sashiko-bot wrote:
> [...]
> Should this clarify that these counters use the kernel's unsigned long
> width rather than userspace's?

The page is laid out by the kernel, so these are the kernel's unsigned long,
same as the consumer and producer positions of a regular ring buffer.

I'd rather not go into compat layouts in this document. libbpf's record API
doesn't support 32-bit builds for this reason, it fails with EOPNOTSUPP there.

> [...]
> Does this protocol break on 32-bit kernels if the producer laps the
> consumer by 4 GiB?

It can, yes. With 32-bit positions a consumer that falls 4 GiB behind can't
always tell that it was lapped. That's a limit of overwrite mode.

> [...]
