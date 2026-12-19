Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.208.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797699241;
	b=1sXnMCHOQ60MDXMim541bbvYvy5wnDZXmfPl5Kr0oDmIN3EvGiYphno5fY6D4cssKzep
	 Bp5f+7ydJ+KmXJ6oUwBkqxE0/ale7MmIrJ3wBkEa7H++ZVKr5Pgh4PuT2/J1PYbQ8olhB
	 Aoo64gE0LiNdBVvA29/eXq4oCrGXzSftEqqTuyjBOOevkdo+GOS3I/vDL6oum6NHMpdie
	 cwLJnpE7DNNutyX85WE/s/Z88j5VOC0UURu7JfOilFwwrhNH8O8kQW7woMNsI+873mTK8
	 Gt9ITIZbiJQqkIuymGuEiLjRm3oghxYjE8cmda8sa3MbmLe1H0sX51w99CeoUrr7T7g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797699241;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=O8GRBP2XPnjkrojOpe4z6aj2VzU7OE9wGLWBoFejJzI=;
	b=QHra7+257Xc0orgYKXx8ss4G6bO/hlJVrLy1B+fsi74df41lf3MSuNPfpuKsOoNmdV1A
	 DhFn+RAmND8qHHKEpdelsppLPwvihe70uC+q80Ftru6Kx2Yly4JDQNxNMuCYb74Lo7PuV
	 x0HwSQ9oBJJyXiUP56fRFj/lZEeJc39SdY+qNPYur6q8kXHhKYl/b7ZYWNLF0rX3xnvu9
	 Sm+5AydrpxZ2NBp9iEwBS51F3iOXs0VgyY31GEcwGsmCZVBfCf4Rbv4ef1yoaTXifU5ZD
	 IX30/t7l9qaeF4n0IpuwFBow3COrmFW6958ztLpyatO7Cf3R+N6PobG+nFsfKD3eykg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=J0JK913B;
	arc=fail smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB2A5606A32F
	for <bpf@vger.kernel.org>; Sat, 19 Dec 2026 16:53:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB2A5606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=J0JK913B
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6b88d143160so3115582a12.1
        for <bpf@vger.kernel.org>; Sat, 19 Dec 2026 08:53:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797699238; cv=none;
        d=google.com; s=arc-20260327;
        b=Tjahx76upETEtg8fJIGYF51devriqU8x0REw+ajCFNaMIQ9MEIGIlRd9GLMegbJYuU
         DWUnBlpoI2VCcH/o3ioVZNlNScEoXvhbX8+gK9QqJ+i/Th33OLZWRPyH7d3DofjWCXV3
         XGMmEFXL1Iypig5s7uMKwfmUosXmnmrXlHBF6yp48JrUW5PapcpGbqrL9A2ypwYDW2np
         0Ksc0+ZoilKrd9p/aczt886Oly/lvil3vJHqodXzA60LCKIwGhZbfpOdgqjnKGO8lO5I
         iJyyYFsIKDRwmbc2GY+h9iXWwrN5qY54NLrexAmJ6wiSINyetWlryA2HIdVa4nIJ1d8g
         M99w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=O8GRBP2XPnjkrojOpe4z6aj2VzU7OE9wGLWBoFejJzI=;
        fh=uRzEYJyw3UEKGsxCZU4CI3ZxL9XtqYKrkYJKfllGIHY=;
        b=LpFlUIABNVOcJ4li7fflGHHuAF/4Br7ciwgGWP1hyME1V3KIXzNHFqab29/Xi/9hqC
         LvOQ+ifmB40SVTwO8HXqiXnItXCQ2B0SPfMVMkkDSKQPeTtZPPOyvUIk+by5avLOhJMS
         My339YjVTyl0ZRYWVbpdO/+03dBy8PUcvbyXcXDb+whVEPNqcPoJOcgMW4/1UEnD55Oi
         2/JH6Oj9pMspxFVp/hf1E6hYxbqkw7IotPLpnoibKYycNy1s8w/STLjmvGVLjSE/lets
         UEdpbTGKqXM1ue0ortz370AwEAAtm7HNF+8vGZSlxF4DbM8KcatGbHL6skegTNXSZn8r
         djvQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1797699238; x=1798304038; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=O8GRBP2XPnjkrojOpe4z6aj2VzU7OE9wGLWBoFejJzI=;
        b=J0JK913B4WJmQkksRb2ZIB+TUXFIsdQsvbSY18w2QNjSkGkKhhkSZu6uxINnu5p6ww
         j74NPhY0sHKnimN2ByjECEzBPchZXiBadMOlPI4qX+rwy9l7FDsAdDb3ieXxWRg90Gdk
         XF4oT774S/yzqfpZsEvN5fEhFhawTUVk4gzTE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797699238; x=1798304038;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=O8GRBP2XPnjkrojOpe4z6aj2VzU7OE9wGLWBoFejJzI=;
        b=MYhXJv3fHy5CgYr/izz6wtsCtHasEx0aPdB4+IGqBoWcK1UGPuQ4FUFK2x6U5UGYm8
         V03myvbCAUiJenS/QgTqsAtNFRiVgL2eP/Uikj0zew28+fLPF6HCeQOnHoQ6GVVIUpbT
         pmzue33Ups3vwr3P/RXsv0nf/ZUDn2QAi0vBbnOJbTS4V66xDE0vl2gTEVFkO6yw6kcy
         kMT1dA72Alfs2on7cd0fabxzi31Yx9OPdhWfoYkkY8DIjoxDGr+ylNkN8QReuUQosjs3
         WpymWAqUULinmEDSSzoxUMTaJ33L7mlCyvyp+MJ/lOgn7B/h3H5GguCHj/r1aS3VETZi
         DkJg==
X-Forwarded-Encrypted: i=1; AL+hErG+65li/aog6/PIakJc+sDl3/HMgGlesonfWEVCQ3dcrxVo58hqx65Z5dZAt27WlsB1Img=@vger.kernel.org
X-Gm-Message-State: AB4q+uGc/is45lMXaCJIx5ZEA430JkW0jgigXx1VV/aYWU+23Qbs/v8W
	2B74u7mYDTFD+7q66a1Wng7B/1Jsx2rsUMeVhvG5nrLMy46GgNOgYuyXkDvZt9dXf7UoareHnbH
	5zEXer66FsvtJQAqJpKRkd/J++U8mPm0ik+gZGb5hbw==
X-Gm-Gg: AZFdTZeFIHN1PIE5Cw64zLd+yllhVaoFPpyImltqeoUGYpkBSjUmqGdBGgkFlT75WG1
	L3dG4bCd3JlZx0SrVd1ywuiwFzaKBBA05kqYaG1tS4vu10tJUkH8FYVsKgNp0hFCiAkAKdPpFyF
	xaeduHNqxDnBfUvIdrI2WN2IPt2hlYSNmUVtU5tdxBSmNk5QrvUn4nsqTJXah88hPG3bRVqBnx1
	eZ/X+13VmyBUceZwY4ssriIf1PEQHrIlVRi3kvDY/dvN0K5jRWr4ChXrIzjzCxw1MPjA2WOTbLD
	Unc2Tfrlw/t+Mc0B3MOzgGrLNo9oBhMiNgYuRXlUcXiJgnBiSL34hLx8GjaMLDhefcDzKPi7k+q
	EQ9Loth9JpjaPky9VaOU6llxg6ub1ero8dQ+rxssVBy6iUIi5YFOHHUR3X0rYCoR8YKVmYaPBOn
	aRkbUywPiKePMyJZD6CPVaPvqLLM33w0FgD50wDJlC8mtUA4ZjtQ/knkr2CnVfNW4e6kvBzMMa7
	WBUvA==
X-Received: by 2002:a05:6402:a01c:b0:6ba:9b7c:d897 with SMTP id
 4fb4d7f45d1cf-6ce6468805bmr838797a12.33.1797699238010; Sat, 19 Dec 2026
 08:53:58 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208174344.478067-1-piyus@iiitd.ac.in> <DNOIHL82V5AX.AEYTVNQJO339@gmail.com>
In-Reply-To: <DNOIHL82V5AX.AEYTVNQJO339@gmail.com>
From: Piyus Kedia <piyus@iiitd.ac.in>
Date: Sat, 19 Dec 2026 22:23:47 +0530
X-Gm-Features: Aa3M54qAK1nb3vr6GWNL_VTJVh8yRPRJ0hR8omjmFYboR7T6UK_ubOD3C8ZDk-E
Message-ID: <CADq=QSxt5hXmR8-uKPaPP+Wx30FC4fyFSbTNQmSbm3W6QU9JwA@mail.gmail.com>
Subject: Re: [PATCH] module: Ignore SHT_NOBITS sections in any_section_objs()
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: Luis Chamberlain <mcgrof@kernel.org>, Petr Pavlu <petr.pavlu@suse.com>, 
	Daniel Gomez <da.gomez@kernel.org>, Sami Tolvanen <samitolvanen@google.com>, 
	linux-modules@vger.kernel.org, linux-kernel@vger.kernel.org, 
	bpf@vger.kernel.org, Aaron Tomlin <atomlin@atomlin.com>, 
	Kapil Vaswani <kapil@presceralabs.ai>, Andrii Nakryiko <andrii@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Alexei,

Thank you for reviewing it and letting us know!

Best,
Piyus

On Sat, Dec 19, 2026 at 12:26=E2=80=AFPM Alexei Starovoitov
<alexei.starovoitov@gmail.com> wrote:
>
> On Tue, Dec 08, 2026 at 09:43 AM Piyus Kedia <piyus@iiitd.ac.in> wrote:
> > Only a caller with CAP_SYS_MODULE can load such a module, and with
> > module.sig_enforce=3D1 an unsigned one is rejected before it is parsed.
> > By the code, without KASAN the copy reads kernel memory outside the
> > image and oopses if it reaches an unmapped page.
>
> That's not a bug. The same module can run any code in the kernel.
> The loader trusts ELF after the signature and blacklist checks.
> find_module_sections() runs after both.
> See Petr's patch in modules-next:
> https://lore.kernel.org/all/20261119-module-elf-validation-v1-1-69a74a845=
52c@suse.com/
>
> pw-bot: cr
