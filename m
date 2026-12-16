Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797383662;
	b=JRW99dsADmyc4SECE8M5wXYOnSUxossGXKGffwHYHBnEWQgcHt/jRxn5ytlLTRA0XwTL
	 uXjIughPAYJajupjsa0yuLkVvkLS6sWarw8JF1b40a9vdZLjpcfQ857HjWAnZes4vdzn1
	 z/SvEWFLqV6Ma3vBl1G2i0NOE6Wb9v8PT8GROdi2F0JSiWZ00lHiVul7iIjCil4l0g+Md
	 QsaBnsacihEIMosiiNL2r/mKEa9fznaXInMGofVczPbMQxSqEFuuP5lDhIAWKTOH1JGEL
	 bX/tvSD4kZcpHWrK5inO5dFGP1OTC5PaGTH5wNtBxCXOT7NBeBpzzBeE5njxQk1pAfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797383662;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=F/H+WrMXurKQGHF6BfwsvO02bVpEGxLyGMnkZHI55CQ=;
	b=Hul/me9xfPp9bdPClE9BfY9wjGwSw60FuNbfPTGGOG9RopJr9h+/V/xjkDSG2AiVlTDt
	 DCigQ8+JTuznT+yINoBTWXs3sWHoIQHyfwfGmvFuYF2NgMMs25FsYS5Rm+6MGXyVHyX8L
	 7BbRMmP/HxgGVdhOkbGBre7X+uH/hs8Psj1LwEHF/Tt478DLEv8cP72vFT2001uVZ1d5J
	 i2ogp+1CdnHRho3ArFxi+6AmUpFkCFB05JpBUfBG9/T7SCrXTsjqXiS87tGTUoyoekhF3
	 ZwPjYXxVJn/EGr46tHvzTydxe8i/eeC2P646A6Cmue7bkcQ9qVSFGanEi/i/2YgEsvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=kernel.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.160.182
Received: from mail-qt1-f182.google.com (mail-qt1-f182.google.com [209.85.160.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9902606A31D
	for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 01:14:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9902606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-qt1-f182.google.com with SMTP id d75a77b69052e-5603e0fe3bcso3643021cf.1
        for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 17:14:21 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797383661; x=1797988461;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=F/H+WrMXurKQGHF6BfwsvO02bVpEGxLyGMnkZHI55CQ=;
        b=0WapkkRbQwB7zaMGDQLX+YNRmrknQnTxosucIoJuVJI5sYt3f8ebUi2YZkJbjOU5lv
         am9KSB1ZgtGuG+sN6rILY8hgVKMa6OvqK5Vu/qQSXrI0XsCgrnluWTLW8czPwfgAf6N7
         R0wG55eA9DALP1qjX23+ORGwbNiremP1ehSfdBOug3QWPd2dlIFoL4fBfEfcjjulP+fL
         51LTdnriesskdChLwI+KTfryW/lbvucHZH1UdMsG5z3DHQAuyslxI5gOlvNwbbJ1llqg
         +UYffCQVD4RO6D5XCPntDPH0pfQJQeUAmkAkXWzuBrVszs6K5jvkpt8ayxI3962DFtYs
         WgHw==
X-Gm-Message-State: AB4q+uGMed/golD7i9Om3vJfYQgOwaLSb0F2L6boyVuqOsJbGG4ZtRZZ
	c9d0SXB96NNY0QPyBb924Ig7lzLsX1WWcThSGzYcb3gtCslWSioQ+dOS
X-Gm-Gg: AZFdTZdDNYNMI5GdP0vRf7IQDAHqcT+cBp+XR3wicqAp0EV+MEY1aCmIm/c8yj80ESl
	Fa4BXjya3fiC2dPdJJBpWBrjUV07PaLhxwbnNMb6eP0coqnLiJ1ZHaBVPWC4eqIh9ECytLjB7Ud
	5dk+BNmR931P8RVwCZ1CzqUscD1968ClROgB3aHkR53FoX+lYUX8gbzsrVHpnF4r3OvfHg4bxbt
	+FTOmp3O+Ph0LiAtihHaT5zydsAH1xga3i3/X0MOrUhAeKX8df1+ImDdN4Y+yfJcVrovlRANPWg
	p+L2yEirHWXduEQ1Nt/yBbL+R0Stp63h4jdafQx7ZiOubfPGXqed37+BUwjIB7RuVCs1C2A2hsz
	QgAtJS2ko1oEyjxq0Xj3QYTLfE3VENd2jSUVEqtBv24wUOeZEAAqVH8hFWE/EaegDKPRSnxWZUC
	oJFMJXVu7XIA1hR6vbCEQQq83f0KZe4U/0y+80BG0F7QbExdzolsBXEiY2Ai0TN8NV02eqxl57M
	JIqzQmz9I2+uwSYGRk3vQLPJInuiaR8G9vZXsfs/vkTrHsInXZ5kdlaGRgmcUyYhx79bKUU8izi
	v3oWzgEFC0+bOuGIeQcefLI91xkd4tdV/XoxboAjjw9DA/KCzsUbPrhmCVZd4TcvtGFRCfhtR3j
	851A7j1++akWQbX6NRWT29uF9bjTnJNaYQ8yWoYPBallDaRROrF39jNERh/7h0pZYjhjNNkGBj7
	gRQCzQpZ0VeEnctDxoWys=
X-Received: by 2002:ac8:5a13:0:b0:55d:1944:a2a8 with SMTP id d75a77b69052e-5603dd37bf7mr22179321cf.50.1797383660645;
        Tue, 15 Dec 2026 17:14:20 -0800 (PST)
Received: from localhost ([199.170.132.196])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9243581c88bsm7298126d6.26.2026.12.15.17.14.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 17:14:20 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH bpf-next v2 04/10] libbpf: Account for the overwrite
 position in ring__avail_data_size()
From: Tamir Duberstein <tamird@kernel.org>
To: Kumar Kartikeya Dwivedi <memxor@gmail.com>
Cc: bpf@vger.kernel.org, Alexei Starovoitov <ast@kernel.org>, 
 Andrii Nakryiko <andrii@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
 Eduard Zingerman <eddyz87@gmail.com>, 
 Emil Tsalapatis <emil@etsalapatis.com>, 
 Ihor Solodrai <ihor.solodrai@linux.dev>, kkd@meta.com, kernel-team@meta.com, 
 Xu Kuohai <xukuohai@huaweicloud.com>
In-Reply-To: <bd23c771481f6d572ec6192571892cdebda38b57.1797349889.git.memxor@gmail.com>
References: <cover.1797349889.git.memxor@gmail.com>
 <bd23c771481f6d572ec6192571892cdebda38b57.1797349889.git.memxor@gmail.com>
Date: Tue, 15 Dec 2026 20:14:12 -0500
Message-Id: <179738365232.23155.17373239190517063013.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=607; i=tamird@kernel.org;
 h=from:subject:message-id; bh=Zb8eeFXSRAK9gutTaZlAfI08DxButCTXSbZzFsyTdLM=;
 b=kA0DAAoW0EwOJRfXEpcByyZiAGsh5eSjvBBJ+0T9mAWA1uNDe2Ly9wDPcEJht18ymSHl/Iff+
 4iRBAAWCgA5FiEEYRXCvWdl27wdae7H0EwOJRfXEpcFAmsh5eQbFIAAAAAABAAObWFudTIsMi41
 KzEuMTIsMCwzAAoJENBMDiUX1xKXGuYBAL7YH+tzdS9QpLghMvX2HgBaX3bfJOaq3kR7v+7138y
 YAQCxRhpCIkFvS4kz2wv5Iia+Fvm11uojSRhCUAHaXRr+AA==
X-Developer-Key: i=tamird@kernel.org; a=openpgp;
 fpr=5A6714204D41EC844C50273C19D6FF6092365380

On Tue, 15 Dec 2026 16:52:12 +0100, Kumar Kartikeya Dwivedi <memxor@gmail.com> wrote:
> +	return (void *)r->producer_pos + 2 * long_sz;

Knowing the offset doesn't solve the width mismatch. On a 32-bit
userspace with a 64-bit kernel we're still loading and storing only
half of each counter.

On little endian, what happens after consuming 4 GiB? The upper half
of consumer_pos stays zero, so the kernel's poll implementation will
consider the ring readable even when it's empty.

Should we just reject this combination until we support it properly?

-- 
Tamir Duberstein <tamird@kernel.org>
