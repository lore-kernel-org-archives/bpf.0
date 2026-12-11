Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797022699;
	b=dEE/3wMvT9NNmMmhxAZrSuu06txC5CQSjeWWCKAGduoHbdJe7CQvk3iTjLAcl7qFx4mB
	 1TnK8pD3XBD/A1qbZv+/a86USx3WuZTiw6kCEZIRARTxXeogGOGNHFnksHe7lIg3lPK9A
	 8Imv0E95EKK3XHqRITu8H0LpPKfhz+2CeJgewgYIiWw8pA6Uutkh3cq1UlVTV29UhWcJh
	 rtwTltIFEOs/WzouJ+JE44wgU852fa8qs8upJDa/Ngl2y03x7j/gP+NxXmq+9AaO40BfS
	 KeD3W0UaxmCQPdouvBi4tVDjuqiBtqt9lrB6aTebYuHW7GCTv5FjqXsJFPQutO1tdAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797022699;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:From:To:Cc:Subject:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=c6ZNwns8acYADFd28kChWoINXlgjyf6kiajJjpH6I08=;
	b=qSGgtfiGsEBsuFQCtW7axwCb6HcKgibLkZ+iscfLDQreoXZNAuPcdP+YLxFFbF1PBq7K
	 8CSrR22OxXPMYGLaQE+4kfw5p7Bco8GnyRKZgOXSbFF78S4GdQ3kJ/f1ZFhvpPjM5cmJB
	 CJpYAMeSZ5I86gdf6fvNYxIwys7wSyBr8ImWd4daHumTRLZTukJbOf3RJzw0lTrpjqh5a
	 lRLLS/5EmpOsOqsRvImENqpUuKF5vbEfX1CyI5T/28NDOQeoz1We/In0i8DNAyRDbyRwd
	 dQda/DaDUSDzCGmYfBEaeKnsbYZZSqSir2yNuObQbWA6AOVwPxq+qLnXBJrh3cCOFVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nHHyigLa;
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACC5E606A31D
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 20:58:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACC5E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nHHyigLa
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3b520f1604fso713011a91.2
        for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 12:58:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797022698; x=1797627498; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to
         :subject:cc:to:from:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=c6ZNwns8acYADFd28kChWoINXlgjyf6kiajJjpH6I08=;
        b=nHHyigLaiEJV5ossrXA7uTURAnmg9ScVSnPksyXFkV7ohwGs6abAsf9BYnULZoLI2Q
         iGYTDbeK9ALrdYnutDLVxtCZjabFfkC9amTCK9yk2ERnQsVgu/sdQ0p4quMtIv9Mw8sL
         2Ittt5ifI8iPCLptbYz8+b+0LZY17jGM/gKzVeOe6HEwcdCSwvj4psIuFu/9DoCmOaXv
         9df7EWXx4XxoPJvL04j4f0OvD/eBrLij+4YsKdkuljAcshWdatPQwOlGmT0Q2CmoJ2zl
         BfzRKn4Bozm6IONq0wLM2M6zP1p5WzjGvxbistEPifHSKjRR+w+FnHnZlds+ax4CGY/v
         aRUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797022698; x=1797627498;
        h=mime-version:content-transfer-encoding:references:in-reply-to
         :subject:cc:to:from:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=c6ZNwns8acYADFd28kChWoINXlgjyf6kiajJjpH6I08=;
        b=f8Gou0RpyNB0uRzz7fcjD0/Y7I3VCdFWWzIusHhkWYjbxd3K2K2ePxqP4zBU4Mm4Dy
         Cf+FJZufzT5phQzXMdfdfGvs0p6BVGB65PwMc0KQIYA/MUgp1I7rOObLzAvbFJyJAkX7
         atsC9BcmPCj7lMLhmy60cXMIpv/dJFoNNrAYDTFSpZOV22s7M8Z7NUyOHqBTWYE/o4Uf
         QShn9qocum8tQme3TuYL6roQxvK3J4/xBXh2IMIQoKC8nFOu4cXaWD1eJHB4HLIkG16s
         3hn3YoAnlBCgxXd62FtHO27bFnpUnmq06k9fY5B1o15WG9HZABGJUDrBp6KLHBX31YD1
         fAKA==
X-Forwarded-Encrypted: i=1; AL+hErHIPQ9ekNDdnzs6TM9Y4RXuH74ltNrGn6b3S7Qj/FUOLgBddggpUfM/u9LYimRpjXEucZw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEwQj2XitCJUWQv3fi7Mw6i3TEwQttSXEiKTyHhY1ZWWjF6xKdC
	YcT4ysejp5DZLfyjTSLObCm+zLKF1Q7+TwFQ7ObhvWsizIhhXqI44mhe
X-Gm-Gg: AZFdTZdARtygnQsJDHQ4emmnbEcQ5O2PgI7NvHkcB3kwbNiJSO9UD/w3Kz1mck52URC
	/uGxZKQBhoI63jRqG9Lu4/Vy4VyCfz/LFMXvdn0A/ziywEqFycgR/Nj/NaU2foXJBApPlkylWe2
	5APzjkI9QwaLy491cMudptCzJ9UNXfnrDpOTGPeIopgDMzM05A+p4sKju5ncUUhq306OV4VntC1
	YlVqD1+DHtULoJr75jcmWKL+Dq0/EzZHSiUW9vw9XvrVRPleb7kPrNeAN6BBjpszT+XAWVP8Lw4
	J9M2FCemZ8PFPetXB5Ekhr0R077DdNDrBzmHmzS4YTIZzM6c0B1SmsPhELmhB1MdHKCdUFID4SE
	/S/67tzQ1c27AhXSm4X3Q/bC3QKwjqL9ane45p8fU/uGTSfd7x7+v8lo2LOO48k1GxMBfiLQNQ1
	c0WOvwrkJb4cRMflZeU/mCvVekdgoLf2j4AvTiXmYziFAvOdpf3rR28kHbFEyY3EKl0o01s2hbU
	CwY6GMRUKoSH13m1QB+jf22JFgxqfjz5j+7gP6TXWxegmCZsU1RY5y4PLvsuvuEckR8/WBBfPHl
	3EOwmScVaqMnPhmSuIjGc+hXggw24BNwP5xw9bMoz2lW9j5ookaAtPl+Ijo5LnsV23CRM0hDctq
	jWpISpEGclh0UuanEpPSLijvz8f1qzgp4Dd8=
X-Received: by 2002:a17:90b:4a91:b0:3b4:f260:72c7 with SMTP id 98e67ed59e1d1-3b8ba7fcd10mr3185937a91.31.1797022697799;
        Fri, 11 Dec 2026 12:58:17 -0800 (PST)
Received: from localhost ([153.61.198.248])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf507f8esm5213021a91.14.2026.12.11.12.58.17
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 12:58:17 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Fri, 11 Dec 2026 20:58:16 +0000
Message-Id: <DNI7DQ8UF870.6JYY2O97MU52@gmail.com>
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Kumar Kartikeya Dwivedi" <memxor@gmail.com>, <bpf@vger.kernel.org>
Cc: "BPF CI" <bot+bpf-ci@kernel.org>, "Andrii Nakryiko" <andrii@kernel.org>,
 "Daniel Borkmann" <daniel@iogearbox.net>, "Eduard Zingerman"
 <eddyz87@gmail.com>, "Emil Tsalapatis" <emil@etsalapatis.com>, "Ihor
 Solodrai" <ihor.solodrai@linux.dev>, <kkd@meta.com>, <kernel-team@meta.com>
Subject: Re: [PATCH bpf-next v2 01/11] bpf: Try a hand-over when a frame
 holds more than a pad can release
In-Reply-To: <086d9f0ac7fd62035340cf7f54a6b76fcb0ad661.1796973424.git.memxor@gmail.com>
References: <cover.1796973424.git.memxor@gmail.com> <086d9f0ac7fd62035340cf7f54a6b76fcb0ad661.1796973424.git.memxor@gmail.com>
Content-Transfer-Encoding: 8bit
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Fri, Dec 11, 2026 at 08:03 AM Kumar Kartikeya Dwivedi <memxor@gmail.com> wrote:
>     /* eight iterators live on the stack */
>     t = bpf_task_from_pid(1);
>     if (t)
>             wait_and_release(t);    /* loops, then bpf_task_release(t) */

Patch 11 alone fixes this prog:

  visit_refs()       9 refs <= 64, no BPF_CONFLICT_TOO_MUCH
    ref_ent(t)       t has no location -> plan->no_place
  conflict_of_ref()  true, the next pass hands t over

After that this patch matters only for a frame that holds more than
64 resources.

drop this patch ?
