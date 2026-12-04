Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796414381;
	b=v9kTsLONeHYDREUJAHHu4LUe9jXr+6KqZcEGbtHQ3b9I2unGhJpPkjSPe3BX5ka9Itfl
	 wksKd7XTCTf5T62WGmFSF3Hfwy2mKsxlDJLSVEZMo+UfmnpcikP63tjgFXyoQZ8VnTaCw
	 lp4MsSDvRlnh0bnS44+TZiWsC5k44fGdTmmD8GYel8336Nv6x+s0vitbjcNVvAx+ou9I7
	 3s0DiXRgEU7+cZqkeDFv5Az2rNJEwQ27y2/CYDXEi21z7fdVINyr46l/QnNwQ6VFmVtYt
	 Kc5tnnJ9J3r20YjC5InZ1Ep/BGMHN4i4XWMp3Yku6DBeCx3WXlYoD8u9gzrhf0RFSng==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796414381;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Lgjeiz3vsAQ6s+8Jok5Brqhojqs5Kl415tpsX2aXRYY=;
	b=KCFXpEWhndG87zJGFVRvDhlb5XKP9uhJ23wSu8P3rgzkDtNBU2l2m4N4zXXpFsPNTbjj
	 IGsz+e5E6xQ8FdlSUOSxrhGNrvQ5pGXSxcTOsozxIEQbdfsm1u2HbHfo6Nfno/HrHp+Ef
	 bPGemsc9EC4E38J7fhPuX4pyu3SQnFkf8nLiT4TeVnoAYJ7UU8nQXLev8EMhfJO2HCRgR
	 OwUDd6K9EgRWL0iEukcmxtUZih3yhrhP0t6TDpF00QSLE+n71ZCoFdlXtT8rocu8Yrupc
	 RR9o865sfPq09kDfdyv5wePRrA2poHmbkM+VmiAe+MtjDTjQk0qZh4h33oKN82MOz6A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LhHacypC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.172
Received: from mail-yw1-f172.google.com (mail-yw1-f172.google.com [209.85.128.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF9B3606A322
	for <bpf@vger.kernel.org>; Fri,  4 Dec 2026 19:59:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF9B3606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LhHacypC
Received: by mail-yw1-f172.google.com with SMTP id 00721157ae682-8b595601695so14211757b3.3
        for <bpf@vger.kernel.org>; Fri, 04 Dec 2026 11:59:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796414380; cv=none;
        d=google.com; s=arc-20260327;
        b=fpFr5CpXWJMSuXEJpL78KhWqaa91yJ14QwnxilsuPNzhvAOrk+HSpHRypUO9Lwiru3
         Bjak6IuQbEhD/CpExQVd11e9YcS3edoWgddISQ2++upGH6VHL+zKEdrXfRoASiuyWr1X
         O780TyKzjmm5sO52h6YFZ3yE+adYKs/X0fZNOewDmUwQld02OyjHV7Mad+7CI/0bpw3e
         TCZ5tQblC/uoYk2b6NzPhX+YwV8g4l0xunltaef1g5edLqM0KPYHa9lLoiDneeYnifhZ
         OZygoOkz83kbdUuVf7W9u7Kaw8OE4B4dquc/ud2jikQeXokDSbiGlJW9RGTBtmmltJRx
         Rn9A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Lgjeiz3vsAQ6s+8Jok5Brqhojqs5Kl415tpsX2aXRYY=;
        fh=uB8gaQAJT65XCAS7v6MoENpIsEKyWg0zPXAwk009NE8=;
        b=c0N5+qCSLY9u07V4/DsinxOBw8a5EDUsGgMAc/6cRpWpF/S5OB3OLbr8P2iAdTVH86
         UlCkM2400Jlj9H9T1OyfRV/IaDBDwuL3ZegsYcftAeN/jetR0NJOvvvXVGznGFg4qez4
         cYPq/rbWAew+DFfkgKeJkTUZRXefNJPvp8zSE/cJqCM1mnk9FKCb4OvLYwF1IeweX6pm
         AvspVk5ZRVK4mkYnVXo/9QhWB3l4YRV0xqAEQjh+lfSop6vEwlso+Ugr+8xAGmBe3UuD
         StOldbc7APvBHnTAjOTdxLygkrBG3/3Ach9W5pmVPOz4dxUtrJdsQE+XAGR4STxi/fLR
         YlgQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796414380; x=1797019180; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Lgjeiz3vsAQ6s+8Jok5Brqhojqs5Kl415tpsX2aXRYY=;
        b=LhHacypCVZPWDPRjWbpMnENGHj/EFkZ15qjmZF+vrc7SbW+l0yHrKLNpAeyNiYTOjs
         u7I1EEh6DX0pp/Ul1Ogbhj9Z+rnYGZ/NdcLrcfJutzYaEYGRQ/aNK3W5R2pbwwXmQoxT
         eGsh8NWek6EQooGLAYu4rJfGd6Fyh56J860FWktfGy+VjEXVY2UC3OoTUAxFgI0cF1DQ
         Kp01dwj2TEvX6vHnS+W5uHQRaXkbQNkPii3vI6dIQrLT8r/KBBC7Dk46ftrwQSbhMxTv
         F0Vbfp9HtG2Ui7hyNPEutDeCCtUmfDdf8RUcFPKoDSZ/VDkVuSxGL3oVoUCyAEQJuMTB
         ps1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796414380; x=1797019180;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Lgjeiz3vsAQ6s+8Jok5Brqhojqs5Kl415tpsX2aXRYY=;
        b=2ZzT8UrVwmyzJJEWGfl9uHVhZGiNNsSUttqkUAm8oZRrGmmLtiCyXvGIC3UoboQqy9
         FNnb1svX0QIt0rnn2Y7X0svqlfjp3b3CIZ4d9qH5DfFJ5bEID60duyGLaygFIP0we4rC
         SwP1u8HvH8E+QwJmId5b+8GnDaVJ50Na6ZXz0y7injgEOwvLPilvAJyXdDH90N4TslVQ
         krqUtGMUXqWkx6H2VKb+VrqBbEruAfZCbmn2frOixxZ6km48pyYUwQG6/KFKA3bTjZxm
         zOj2TV9dOPEvxailFOaLs2CEhnzzoJGJoriB5Db73eYHW1WMvTbG8QEGeBmflWa3duBX
         lGkw==
X-Forwarded-Encrypted: i=1; AL+hErHx9SfYJx2SWMJUtLoCq1k8SuO+7b7G6pEXSUx89+GoI9xDL4f54gj578z909eJtgYGEEs=@vger.kernel.org
X-Gm-Message-State: AB4q+uEi5Vt79uCG74LnzxvCWletMP4/3MKaTWNTQNhEBG/lTVxI5U2y
	eZ01KBfCELNOCkNu1qSeCv5G5g6JC1kWeHPANvI4CKFclG8uNvUeoW8WRjrB+83ismendOd33G5
	6ZgRaVyuqXGd6guMyTZwWylwnNJXTaHk=
X-Gm-Gg: AZFdTZd8lw9ZxMXY5zCxS8jK/6nJgJ6nY5CwSiG5kV4NI10YbHsDS2Ika6dmQKRYgwD
	JUUfXYoBEB/pZy79YeQXl0sPPlq6N/uMpPe44QqFUoVhueGYlB2cH1SvIwzHmYZnGds+svkX6tz
	kuQu/JufBxheZQGCWPxoBa3Ns590Xpf3ZNkmbSt1jml/7UA2CVL5CEphxhoCMmtLwBk90WaVmyn
	BF70YtruE0FE0U+E3m12qXt0n+/T/utlR45ReYslQxxLOSsavx7MmUqbD/xFlnVtnRT08RQo64L
	R2FHo7pdmaYst8+5AFZsKjNDo/J44I6SrcSLe+Q6LWPyxCO5TS+/SMkOobJcxLs/mcX1/HQDg3d
	KFHa+0GNlvo12FXaMqfZo4nHJKg1Gqq2bb5KPQQ==
X-Received: by 2002:a05:690c:60c1:b0:8b4:e2be:7a6c with SMTP id
 00721157ae682-8b660d39e42mr13684887b3.32.1796414379735; Fri, 04 Dec 2026
 11:59:39 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204155438.1413411-1-a.s.protopopov@gmail.com> <DNC7I5Q38GDO.3OL0XC66PVI5U@gmail.com>
In-Reply-To: <DNC7I5Q38GDO.3OL0XC66PVI5U@gmail.com>
From: Anton Protopopov <a.s.protopopov@gmail.com>
Date: Fri, 4 Dec 2026 20:59:28 +0100
X-Gm-Features: Aa3M54qMXqN5uKKXqAqg0zv7x9U-qB_gOckYrJw2J_BfBdoYIXyvzgBYL-0867M
Message-ID: <CAGn_ityzrRzgYShoaHiUUn_2X3sryVaZ9w8NqukfcWKBD41MfQ@mail.gmail.com>
Subject: Re: [PATCH v2 bpf-next 0/6] bpf: Use the xattr kfuncs on six more
 inode hooks
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	KP Singh <kpsingh@kernel.org>, Matt Bobrowski <matt@bobrowski.net>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>, 
	Mimi Zohar <zohar@linux.ibm.com>, Roberto Sassu <roberto.sassu@huawei.com>, bpf@vger.kernel.org, 
	linux-integrity@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 4, 2026 at 8:48=E2=80=AFPM Alexei Starovoitov
<alexei.starovoitov@gmail.com> wrote:
>
> On Fri Dec 4, 2026 at 3:54 PM UTC, Anton Protopopov wrote:
> >  fs/bpf_fs_kfuncs.c                            |  55 ++++++++-
>
> Pls do not respin due to bot findings until you get an ok from Christian.

Ok, got it, thanks.

>
> pw-bot: cr
