Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.230.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797599181;
	b=osp+B8BhS5YVIaOisMN11x+pZb3xSXQJ+paSXGxSOkBcuoogdBfpGMIMW7zAI9MW8JNa
	 1JEaLTJY5HNjADQjOu1XuQxkY6hGlTXPsJf5b8SLVWXUI1129/g6vlKjsdyZKsi+U0IzK
	 vHeu+FYzc3yW+L+BCGjyWMkswbVwjv2/x0weWmwxqRi4Tw4o9WDAcYVElne8m2FS3LQAe
	 sotxIzedQnJfWJbac4pvqoG4WmWL3toGUD1hsqTcSvi9MY88VGee3gLue9OZk/UN/Ebec
	 VGGHWiJ1/I+sKr3lVAXnb6oMNhikxogzLMJ2+8n61ck9cE/XEV2opEd+8yQq3lAIP5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797599181;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=Ndc714SVPbgeC0dVs/lyL00sjYtG4MJ2W1XH3MOWOUM=;
	b=ZvzxlmVvxfQdutANMT+lqTm7KVl1uiBuGAy+kogodV+lJHNnpBbBTgvOkfYVvLe3/BeF
	 Ubr61oQ32WrVlM3CwFB78mi5cBYX0Gf6r+tKUTFfi9GxSdn6LOy9KEFmjzcY0Hy4b8FKw
	 9YpCb+yr+BOv3WAaBTSJ4g8KQMpwnYN1G6UWDBeFIkikQexSzCVRqKJx8UlrbRgYVtKxr
	 HdMiLRNX/dFfl3d3goEhXw0Nj9hBhcljyP72VNGBBsuHx//yYbZetArk7+swF6tA0ZvD1
	 dTxEtGnY/vdWc220Ev2KDbNgm5UzyWcvMW5d3xtAK3YCfvstgNT7nVSC6/GEcSBMoUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aXVofmUo;
	arc=none smtp.remote-ip=74.125.230.135
Received: from mail-qv2-f7.google.com (mail-qv2-f7.google.com [74.125.230.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38F58606A680
	for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 13:06:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38F58606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aXVofmUo
Received: by mail-qv2-f7.google.com with SMTP id 6a1803df08f44-921df3fcd6dso12240276d6.1
        for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 05:06:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797599180; x=1798203980; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Ndc714SVPbgeC0dVs/lyL00sjYtG4MJ2W1XH3MOWOUM=;
        b=aXVofmUoZmmmk3StFuXz4GH69E1qGbnvWG4XHyfH7fLcYPao151I2VdC9iV2/MsOW/
         ILKIgboCFShDZK9h9BuWqxrlhmd4n+gU/wVgQt63RQ5cKzwLbKuweuu56qMsxh7bCRee
         7fkF13jvULuJCmzF/Ica5jAMj6JgFteP+nw1o6L2M9CuT9I0gDDx6WSmib3rdZ9Sai4u
         oElPs/RuehJuFrWP5fKR0WSSByyboW37aoZx3i7VqJrMs1shn54fRRtomJ6z6zl+0lyO
         ov7s0X5GQgRjehI5sxfKY+MdDFcy3LAdJJHleJhBbqgdflBGJjRLwG0uySc0PT+Dir3l
         obOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797599180; x=1798203980;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ndc714SVPbgeC0dVs/lyL00sjYtG4MJ2W1XH3MOWOUM=;
        b=00lLwU3kM3Tz1znxtDE9xcXI665IkP29P0VVaHVgY8xK+YfCXeMvgjg+8KABE+J8b2
         hfb3meZagf+6VjoWNkwPXqfaQey4tMSLsD31AWRM+fvg68UMzOSq7rx9u+0YT7hROhLs
         IvQvTwspD8YwH52VhTUUZeD87e/TfLgnVaHO25NdSufnsjh1jUtj64ceeGHUt3yMAtOb
         UBkF2fe6CUdQeQ4FSJuJCHWyekjdikobAlNbeoilFb2ZknngMGuDIIZ15G1VIF9nO5YI
         5aVh9ggfmPk1kiUb9Ke3shkJa9v0QZdpIUeQ4cR+1rvx0uSmnEyDT+wOO7m1Zzm5jI0/
         /xXw==
X-Forwarded-Encrypted: i=1; AL+hErGD5kML+Bri4s2DgzJVxZgfVAjVa1FWXOJd1Q81nlT0ECoiThgvN53xUVys3UfJshn0lgc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGFoNjYYACDgY5DKeJROnEYJzPWojGXaLS+WeYTx2P7CLGO5BgU
	GaJDJZoDcRim4sBpFSD3QIjpjanW5ZZxEo4rdNzOXMoBf8JV9OCKQbwVNy/Nii8jS3Q=
X-Gm-Gg: AZFdTZf+ls4QLU/1moxFv2sDlJV+6lCkVE3PCdPVe29qk0dc2x2riUhF0mIsRMKFouL
	w1XlkbSAbQKJi9S9O8H8lJBGb6jS3fpFAuTwpuRgVOorRNWY8iKvbh467ehtlIbu3vCumWGYClM
	5YrPVf35rNTbOrfLUg3MnLz9qm+U/fhCx/5ysWQOWCdWx5iA9UwsBbVDWrgtrD6KwqbZxCI1xo4
	OGl73VtGKokzOv02u5CnOGzzpHoc3sKlzCh408fd/w7vGfFKXcMlQFwlscQk9QQezZ2VYziyOe/
	+O6Qbz371CEs6Y2dqzLtHAwHc7lysF8EP/EEyUpgU5UVX2chCluKpde8dfm6yjJuhf7BGbQOUY4
	EhrchYPHH0z5lz+KBJiThTT6gdVlrKXZkFZ7C/4+232P3paSSYbTjLlbSxbIisG6dx8iXCUYxJJ
	0arjQi3gprZWAM1ZijjYvh0K8btDCGP81zHEvJjqSYwMDhb7BzZKtPmV8YdWfWsgAxdrkjS6UrK
	znemx0c5GQ7zwjUYComs1XJjMCeJpI+QL8SJi89sVdeARH2oEYv7UuhXkL1WnuYNdMVN0ZHjc7X
	/eZJeECw7Ovy9Xn2/kTc5IQWufaciPufoSJMeT/YaZZVxjAgLEDktTvwmfA6kXjJS69hn3hAfM0
	k8ql3QSSPNicciSiyylWKgaXGEd7CyRyvuJ4fMk54AH2xSSbqWAMd/eVAsg==
X-Received: by 2002:ad4:5763:0:b0:924:3d1d:1e07 with SMTP id 6a1803df08f44-92460481aa1mr39659006d6.46.1797599180081;
        Fri, 18 Dec 2026 05:06:20 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:53::])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9244979bfb9sm48171406d6.43.2026.12.18.05.06.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 05:06:19 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 18 Dec 2026 14:06:18 +0100
Message-Id: <DNNVQ69HDAGW.2UGYEZUKS43P4@gmail.com>
Cc: <ast@kernel.org>, <daniel@iogearbox.net>, <andrii@kernel.org>,
 <eddyz87@gmail.com>, <kpsingh@kernel.org>, <matt@bobrowski.net>,
 <shuah@kernel.org>
Subject: Re: [PATCH bpf-next v3] bpf: Free graph roots without taking the
 object lock
From: "Kumar Kartikeya Dwivedi" <memxor@gmail.com>
To: "Quan Sun" <m202672221@hust.edu.cn>, <bpf@vger.kernel.org>
X-Mailer: aerc 0.22.0
References: <20261218105201.1446236-1-m202672221@hust.edu.cn>
In-Reply-To: <20261218105201.1446236-1-m202672221@hust.edu.cn>

On Fri Dec 18, 2026 at 11:52 AM CET, Quan Sun wrote:
> BPF list heads and rbtree roots can be protected by a resilient spin
> lock. bpf_obj_free_fields() still requires a regular spin lock to
> destroy either root. If the object only has a resilient lock, cleanup
> warns and skips the root, leaking the references held by the container.
> Surviving refcounted nodes also retain their old owner.
>
> Since a3a81d247651 ("bpf: Cancel special fields on map value recycle"),
> map update and delete paths no longer drain roots while programs can
> still access the value. The remaining root cleanup runs at map
> teardown, in the memory allocator's element destructor, or after the
> last owning reference to a BPF object has been dropped. No BPF program
> can reach the root at that point.
>
> Drop the lock argument from the two root destructors and drain both
> containers without taking a lock. Clear each node's linkage before
> publishing a NULL owner, then drop the container's reference. Keep
> accepting graph roots protected by either kind of lock.
>
> Add Alexei Starovoitov's regression test to verify that a refcounted
> node can be inserted again after its resilient-lock-protected roots
> are destroyed. The cleanup changes also follow his review diff.
>
> Fixes: 0de2046137f9 ("bpf: Implement verifier support for rqspinlock")
> Suggested-by: Alexei Starovoitov <ast@kernel.org>
> Link: https://lore.kernel.org/bpf/DN4SNHSNQ7E8.1Q1SW1CKDHLZS@gmail.com/
> Signed-off-by: Quan Sun <m202672221@hust.edu.cn>
> ---

Please split the selftest additions into its own patch.

pw-bot: cr

