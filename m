Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797036733;
	b=d19oZX2XP38gPFHY2WwBbMNg2mu2xxGV3Brf+jqy5AqMnvYfLs6zxCgFM2lzm5JyopdI
	 oB/zplDMS2DrqNeq85NLpjTXY9MWYMsiMWhd+3RiHaish+SqTpgiZMZg9RmWIkPPqG6MJ
	 rVaTR8XbHiwpewsLXYZcGcY7fYd6LVZ+8clSJOXRQm64ZRVITCYplrkDChWQB0Jfvsf6k
	 /18e6cfnh9spBwwGe8dbznrxaVzmVeSd4zIjdFRYDx0RvBljNpWflI2ahZczcsqUNc0VG
	 ljE0mzowsF18XxpFbyJXLp/S+EzoEbup/2fW6iakutgvemdxh19KJfv/1VWDF6bhwpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797036733;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=AqxAyZTLhmzBPDeQ8asHnX9ZQKjitdf8LxXEQnnFNTs=;
	b=NAAj40zmiHMHH26J6J45gPcfE2qIdPpNdXUNexO73ZT3y4DdaJIls8PzPAVsO4PunncB
	 rhtqIohlVadz5l2EZuEIZy2oQWi8UxfryfOj8IBv1AoJQnXNz1k3Pmot6ipobxHiKWdhe
	 ybfkCa1K2Np1QoMX4ov8qyLGnYTJOhnYb96gmKnv50dZ5VAM7JJ8OlEeHFEKwuA/ZUqcs
	 jnzoLJtR5J6FQ1K391+vl2s3H10tIFe61xhivUo9ST+Tc7T78IxLtlxGO3OkZWnHWB5S1
	 m2MCCwz22NL9mKhVnQupQRiba2Ry3rfqkgvrkvYQ4ZBLDH/napiaOXBwcbMh60RpjAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FnjeSfId;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90B57606A31A
	for <bpf@vger.kernel.org>; Sat, 12 Dec 2026 00:52:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FnjeSfId
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 634961F00936;
	Sat, 12 Dec 2026 00:52:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797036733;
	bh=AqxAyZTLhmzBPDeQ8asHnX9ZQKjitdf8LxXEQnnFNTs=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=FnjeSfIdZHxLiENRUUGr0X5zNbVIQfuFzTS3iLmAAjihoYQgi7/GbviLXSYlXUR+U
	 Sh9BHX5xEOpMBnS5sDQIvVP/j0MsKgyaVnkqdnzgvvw+7dTJobcHMKpbWFe6Ny+kqs
	 T0E+sm98C2rTthkfEiQyaZGw0hma8/plkh6isWhoWWDWsGAXdnVzmq1apJP3XsBS9V
	 ZSKRo9J87SBhMiipZnqlBgdL8hY2GpohMbN5rtmE7xeeUY/ATR+iXx+VUc25z4KxrC
	 UR5QlVfjz5v/XE6WcVljYFheVPPH0x2/aH5vbyk4zxk92WMNvbhJXtRecnpK2w5eTG
	 Xto9LqDUXlVFw==
Content-Type: multipart/mixed; boundary="===============0051762456981320334=="
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <b26e666e805bb6cb1692055e5c8070db2de9a63a08bcba2aac6634c9583085c6@mail.kernel.org>
In-Reply-To: <28302b461a81d2450530467f6763f72e0c216253.1797033492.git.memxor@gmail.com>
References: <28302b461a81d2450530467f6763f72e0c216253.1797033492.git.memxor@gmail.com>
Subject: Re: [PATCH bpf-next v3 09/12] HID: bpf: Fail the operation when the kernel cancels a program
From: bot+bpf-ci@kernel.org
To: memxor@gmail.com,bpf@vger.kernel.org
Cc: bot+bpf-ci@kernel.org,bentiss@kernel.org,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,eddyz87@gmail.com,emil@etsalapatis.com,ihor.solodrai@linux.dev,kkd@meta.com,kernel-team@meta.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Sat, 12 Dec 2026 00:52:11 +0000 (UTC)

--===============0051762456981320334==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> HID: bpf: Fail the operation when the kernel cancels a program

TL;DR: A cancelled program returning -ECANCELED may not stop the report:
hid-haptic's play_effect() falls back to hid_hw_raw_request() on any error and
may still send the partly rewritten buffer. Is the claim too strong?

> diff --git a/drivers/hid/bpf/hid_bpf_struct_ops.c b/drivers/hid/bpf/hid_bpf_struct_ops.c
> --- a/drivers/hid/bpf/hid_bpf_struct_ops.c
> +++ b/drivers/hid/bpf/hid_bpf_struct_ops.c

[ ... ]

> @@ -277,6 +277,23 @@ static void hid_bpf_unreg(void *kdata, struct bpf_link *link)
>  	hid_put_device(hdev);
>  }
>
> +/*
> + * What a program returns when the kernel cancels it, which ends the program
> [ ... ]
> + * ->hid_hw_request()		the request is not sent to the device, and its
> + *				caller gets the error.
> + * ->hid_hw_output_report()	the same for the output report.
> + */
> +static int hid_bpf_cancelled_retval(const struct bpf_prog *prog)
> +{
> +	return -ECANCELED;
> +}

The commit message says "hidraw and hid-input fall back to SET_REPORT only
on -ENOSYS, so the report does not reach the device some other way", and
the comment above says the output report is not sent to the device.

Is that true for every caller of hid_hw_output_report()?  The haptic
driver falls back on any negative error:

drivers/hid/hid-haptic.c:play_effect() {
    ...
        ret = hid_hw_output_report(hdev, effect->report_buf,
                                   haptic->manual_trigger_report_len);
        if (ret < 0) {
                ret = hid_hw_raw_request(hdev,
                                         haptic->manual_trigger_report->id,
                                         effect->report_buf,
                                         haptic->manual_trigger_report_len,
                                         HID_OUTPUT_REPORT, HID_REQ_SET_REPORT);
        }
    ...
}

The call chain is haptic_work_handler() -> play_effect() ->
hid_hw_output_report() -> __hid_hw_output_report() ->
dispatch_hid_bpf_output_report().  The buffer the program writes to is
effect->report_buf.

When the program is cancelled it returns -ECANCELED, and play_effect()
then sends the same partly rewritten buffer through hid_hw_raw_request(),
which reaches ll_driver->raw_request() unless a hid_hw_request program
stops it.  So on a haptic device the report still reaches the device,
which is what this patch is meant to prevent.

Before the patch the same buffer went out through ->output_report(), so
this does not make anything worse.

Should play_effect() fall back only on -ENOSYS, as hid-input and
hid-google-hammer do, or should the comment and commit message narrow the
claim?  The other in-tree callers of hid_hw_output_report() that also call
hid_hw_raw_request() (hid-cp2112, hid-sony, hid-logitech-hidpp) choose the
path by report type or quirk.


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/48905891287
--===============0051762456981320334==--
