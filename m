Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797096571;
	b=nFEvN0IjtQTFxNFmNogv7S2ps5FHRwfaoONgGMYhkodh19Gs6xcCqDBzKPuuDfzYJA4G
	 IKWMIfM+hxLjiRSrqJiE0Dd8pzqwVCL6ujPqlZGHLcyfBgOGH4eCQLc9rHoB/fRPQ27uZ
	 CYaxGy1iWuGoXHGvsoCfffWo8sN3x/9h2SkTJZDoQh+dwwWl9eHCoebQM5fALRlT36U6t
	 U0wPlqjPIGE2vsagNo3IQ5r29pV9eVr8QED60LI8gGe8nfRpY3KNw9ghoI8oB20mcufvt
	 Pc6NxQ27hb+nHhxh9Rn8uJHNsF0OcgnTF6/FTH5JapZtaX8oGOCqaALUP95ZoXNfbaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797096571;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=IL6jgq8qrXfpUAgONgO0E1bLEz+5Afi87TcY1+v+wwY=;
	b=SbB5XNBmbele6MH7J4F6tAelPL6VvEzCj/eFFEIAMLVvBjNDLRbaNXwtt9qf5ndmr2Ow
	 S1N8DUUbtuKIEL/Oh7Rfir2NjbzpsKsnHgiqkrWLjszLCWQgNO3UlOYgWqUve8JrByISF
	 /0fzFrrcf9q9W+X6ngsSnpf8ijsjLGlvqnZVzWxpU5C2puiLVJ6Q0U2ESOg1+TwHqWL/n
	 uwW4FpYLEpBSdPyI4K0yB43dsI6XopWo8yVEB4H0TGi4Zo3R0l9z3pYpK9VaveME/H679
	 AAC+8fZnQQAT0LnEmjNxMunpGo/0Eiw8f1WkINcx69P/ifUnGcjBThGFFP+w/TfFbSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B9c6IxZW;
	arc=none smtp.remote-ip=209.85.221.174
Received: from mail-vk1-f174.google.com (mail-vk1-f174.google.com [209.85.221.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B205606A31D
	for <bpf@vger.kernel.org>; Sat, 12 Dec 2026 17:29:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B205606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B9c6IxZW
Received: by mail-vk1-f174.google.com with SMTP id 71dfb90a1353d-5f03f54a003so1356536e0c.1
        for <bpf@vger.kernel.org>; Sat, 12 Dec 2026 09:29:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797096570; x=1797701370; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IL6jgq8qrXfpUAgONgO0E1bLEz+5Afi87TcY1+v+wwY=;
        b=B9c6IxZWVzLvb9GsaDglAanv0JiaO5N1p23btYhSOhP1pg7mMqm3Ys4Qa/DWTv07/k
         psPh4I+IgqWzq3NrhB8b9GtbuwEoobQXWcpY71le9VqAGdb4H3l+g9B4Nxy1rq1Ngptm
         65pRWtWOlJ+hMmQlFTkOeNNQu6HQ/eY+lSJveeBkn/9ZCbZCwtGBOtflo558Nhdug7BC
         CF3ClyuML3fzLjhX6qeqZnkAbF5N76WarFMtwbS/wApD8AQbDngPgq0AFyOukGDn9nG8
         ptaRVgpVWrlJFsdH55rfND9F9He8EXOXsdlE0bYI/NYJIEK3CdQt8dI0JEFdHIaMtVHr
         igHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797096570; x=1797701370;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IL6jgq8qrXfpUAgONgO0E1bLEz+5Afi87TcY1+v+wwY=;
        b=K4oZhBY9CdOM9W3u07nfSZlB9iVjgeNoH0D2bVwGAjnwRz1oJP5EZEf/BZksdMqQqk
         oJuichEchoOszMbpRMaevXv+I3ft/GjvASPF40akU7+ddCNDRVhFoL0HzAZyuo3wQtAZ
         QCKtwFL1X9G37vIL+uvNfuvei6m9qfXbp7BANiVlbVOAi6kU83hWALJiMPKH+k34vvyz
         SaHMqpUvR9MrV8HGolVzrdBgI8GOodDMGO54d5t9eZsBs228GbNGB1CDCL5RP7Ftlcf/
         bD6ecHlNwFlIhYi9CuQWyNhOsg742GgqhUZ96+OOPCDXLivxdKjsC7br7ekO6kTIrFE3
         hxBQ==
X-Forwarded-Encrypted: i=1; AL+hErEDvmLXD/bmq5S4icmOKMJxqwmzg4U/g1xV9WQ51ReGDiESOzM+0nbm7UjRq3CB+yugPq8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHUw6E71M6f7KD43zoJP6blOLmiyJDwf/7p07L0qvVy2pgdpjeJ
	tkokofVcCX4LN8PcAFfm9LsApg0WmqvM+KFVixtu/Y3HFQXYkbe3CLX7
X-Gm-Gg: AZFdTZcn2QP+3QkdSgP7u7+NRHwhhh7nr7L0B8rkvIcHfywqh364TdC6FNyugGQnQ2J
	TwwTlNJGyneoGkhRauAY+GZZLNxL/SMQL5Q5rDYfaYyJPrrsmguoDRLw/g76iCuYE0DD20h+4EY
	bHGI8YwO1mqAriWHjkTsiyHgXkkn9PA/4FSphaCfvcroo+f8O4f0VHh5OvuVfAd9uHejje7hm+b
	BJLXeOZo58mUgL278mIzAd3aAvxTMfGrUN+bWoWRWJ96EfK9ZTmS9MB3GCvLfasDPirnMQMzS5x
	l2k8Tx6Mk7Fwgm0Fl93UGUFTHcGLP3U5u0HG1oyJx9BRoBhSMCfhDimudY29m9FCyT3oxSS2CMk
	H+c+4nSicjZ0AEfBKqMRXaotq9iib5ssKpbAxvzYzsoefa91buRzjSjPVl7837yCVgWOlfbCtpW
	ivDBYFdiTcdotPw3eavszAoqoYNNWtz6iRXHXJzOShAVbxlDDUGlzG95xlru0lVSjXC4ckGeZgD
	n+QeeeF/BhqOsn0s0wcEl2jRU833h4bQSgJcBy+j9JDLrlKXzVlHaLP2wLSvAEpDDwiInTyCYXQ
	Kna6dS3VXCWVMRz/Uy3qlOocxjjm9qUiRZ0kUpEjHEa/xW7Wjr8VoHaVoEWY0WNA3hb1Bih5gCJ
	VxgfggUjkvnGAGjuvK9X55xx4gM6cKkcT0A==
X-Received: by 2002:a05:6102:5490:b0:7b2:f3ff:6b34 with SMTP id ada2fe7eead31-7db8dcda418mr1564733137.1.1797096569811;
        Sat, 12 Dec 2026 09:29:29 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7db91ad0659sm291924137.5.2026.12.12.09.29.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 09:29:28 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Sat, 12 Dec 2026 09:29:25 -0800
Message-Id: <DNIXKCSQJXEM.289WHLVGSEZWD@gmail.com>
Cc: "Daniel Borkmann" <daniel@iogearbox.net>, "Jakub Kicinski"
 <kuba@kernel.org>, "Jesper Dangaard Brouer" <hawk@kernel.org>, "Stanislav
 Fomichev" <sdf@fomichev.me>, "Kumar Kartikeya Dwivedi" <memxor@gmail.com>,
 "Mykola Lysenko" <mykolal@meta.com>, "Willem de Bruijn"
 <willemb@google.com>, "Paolo Abeni" <pabeni@redhat.com>,
 <netdev@vger.kernel.org>
Subject: Re: [PATCH bpf-next 02/15] net: track XDP activity through the
 installed program
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Nikolay Aleksandrov" <razor@blackwall.org>, <bpf@vger.kernel.org>
In-Reply-To: <ae4fe65c-5c7f-4165-934a-93243ed16d7b@blackwall.org>
References: <20261211123044.4037985-1-razor@blackwall.org> <20261211123044.4037985-3-razor@blackwall.org> <DNI7Q9JEWZ0N.2N99E4SQKRC0C@gmail.com> <d531f323-f2b3-4f7a-8fc8-579b433bb745@blackwall.org> <ae4fe65c-5c7f-4165-934a-93243ed16d7b@blackwall.org>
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

On Sat, Dec 12, 2026 at 05:05 AM Nikolay Aleksandrov <razor@blackwall.org> wrote:
> The series conflicts textually with Jakub's XDP propagate changes in net-next
> (63e4bfec2cd7, 390095fe5405, f564749b3b26), 1 hunk in net/core/dev.c.
> bpf-next will only see those commits after 7.5-rc1. I can rebase after rc1, or
> the conflict can be resolved at merge time (to resolve: take net-next's side
> and replace the static dev_xdp_install signature after dev_xdp_prog_id with
> the 2 line int dev_xdp_validate signature from this set).

after rc1 would mean that it will go into another merge window.
Explain the conflict? If it's minor and we get netdev acks,
we can carry it in bpf-next and ask Linus to resolve it during merge
window.
