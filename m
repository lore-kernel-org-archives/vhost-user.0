Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=49.212.243.89
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798812331;
	b=XythQ3KDs+Qtu/muSwNLIRO969kckoPJoGhN9qNQWeafzh1gseVGgnBuG9g/uzu8oaHq
	 0qBRY12sk0wQFOiA1HyTazzczYqTuOA3nCUdLdg4y6Yjv884+2ClOOOHnNyovLKGS29bS
	 A+U1w8hG1LTQ6ukI2XVkYd0OWFPA2mfM7cD/BdnAUPBw0qCGxnphtV14WUwOs3rpyVyFJ
	 Sj86/PmNi3EsTs3W14RxJoGakD2RXQyGD6KpOHAolrBDsLHfgoyehWA0q2zxPKwGW3D5p
	 vGsRxviQJogQIj5895y0AScIYCfYlVO3yfGgBbjOLfIxIJPYva1j6bf4b6Ujv5S3pZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798812331;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=w8FdLup3MuXKUroZ5v82nlQ+z1s5U/ZPP37x4B1q66I=;
	b=sMKV52MCjNvHWdvqKU8jOveMbX0CYlaaLfEXVwjjGbr70tixifgzpK2imEwhyIOS0ip2
	 tzdTQ+18xvGVhK09W0QymiqgNEfnKIyzdf4rok8QeqJRMzOWkumAbwjVbqQ7nMl3iJT80
	 mEqqb9nw4qOVVAZn4jVpfLEzKF8gcf30jcs6jS+NTgysAptgutlq9QhxfA8g38fhhKl2F
	 SC0zxRmrQFZIkmx0CJ5bFRxNo4Zue1qZBUJlRG03uAX9WoCao3HQ9+ximhfrpRyzFkgXR
	 4vSfiM/zFX7LHinwpNc8DJN/m7uju5ACZx85GXaEuNqzVnnD+h+Ac6pEMbiE66yqGww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rsg.ci.i.u-tokyo.ac.jp;
	spf=pass smtp.mailfrom=rsg.ci.i.u-tokyo.ac.jp;
	dkim=pass header.d=rsg.ci.i.u-tokyo.ac.jp header.i=@rsg.ci.i.u-tokyo.ac.jp header.a=rsa-sha256 header.s=rs20250326 header.b=decyuH53;
	arc=none smtp.remote-ip=49.212.243.89
Received: from www3579.sakura.ne.jp (www3579.sakura.ne.jp [49.212.243.89])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C993606A31F
	for <vhost-user@lists.linux.dev>; Fri,  1 Jan 2027 14:05:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C993606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rsg.ci.i.u-tokyo.ac.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rsg.ci.i.u-tokyo.ac.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rsg.ci.i.u-tokyo.ac.jp header.i=@rsg.ci.i.u-tokyo.ac.jp header.a=rsa-sha256 header.s=rs20250326 header.b=decyuH53
Received: from [192.168.10.153] (p865013-ipoe.ipoe.ocn.ne.jp [153.242.222.12])
	(authenticated bits=0)
	by www3579.sakura.ne.jp (8.16.1/8.16.1) with ESMTPSA id 701E5HQA051050
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NO);
	Fri, 1 Jan 2027 23:05:17 +0900 (JST)
	(envelope-from odaki@rsg.ci.i.u-tokyo.ac.jp)
DKIM-Signature: a=rsa-sha256; bh=w8FdLup3MuXKUroZ5v82nlQ+z1s5U/ZPP37x4B1q66I=;
        c=relaxed/relaxed; d=rsg.ci.i.u-tokyo.ac.jp;
        h=From:Message-ID:To:Subject:Date;
        s=rs20250326; t=1798812317; v=1;
        b=decyuH5377L+XgTq2W7bVYVHRXS3tyy4bXT6AUEtPDpNnpuiewWx7i0qXp2ApH2W
         UFDjNL8r4k6uRQd3cF7LipS2zB8hXWetoT698hk0N0/gYILIdxSK/hT0FVw2UuwC
         0wD5z01A53cATD+/SepIgvVlKAr2gUgIcc1FHdn2m7QaONyX0qfass5nTYk5x+Md
         W5jsw1/2X5c4I+UHbvozJlJ6/Aa+m5QJfqHKMI1bxR5bp40oDVjAkKlaJn7dC7/n
         F9K7tWzKqCZMgXWKpJf0HvBvPO9k9kFfFThCJB1kzCMahUhLNA9JFwBLbzVWWvbb
         y2feYn2JrW0Kn6oa6uBSDg==
Message-ID: <f151e8fc-ffe6-4d36-8d30-16f8c9e2ef14@rsg.ci.i.u-tokyo.ac.jp>
Date: Fri, 1 Jan 2027 23:05:17 +0900
X-Mailing-List: vhost-user@lists.linux.dev
List-Id: <vhost-user.lists.linux.dev>
List-Post: <mailto:vhost-user@lists.linux.dev>
List-Help: <mailto:vhost-user+help@lists.linux.dev>
List-Subscribe: <mailto:vhost-user+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:vhost-user+unsubscribe@lists.linux.dev>
List-Owner: <mailto:vhost-user+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v9 13/25] docs/interop/vhost-user-gpu: document replies
To: =?UTF-8?Q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>,
        qemu-devel@nongnu.org
Cc: Dmitry R <rdmitry@taktcycles.com>, "Michael S. Tsirkin" <mst@redhat.com>,
        Stefano Garzarella <sgarzare@redhat.com>,
        Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
        vhost-user@lists.linux.dev
References: <20261230-issue-4848-v9-0-9f9056a52521@redhat.com>
 <20261230-issue-4848-v9-13-9f9056a52521@redhat.com>
Content-Language: en-US
From: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>
In-Reply-To: <20261230-issue-4848-v9-13-9f9056a52521@redhat.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 2026/12/30 19:08, Marc-André Lureau wrote:
> The protocol does not say that a request with a reply payload must
> always get a reply. QEMU did not reply to GET_EDID with an invalid
> scanout id, and the back-end, waiting for it, stalled its control
> queue.
> 
> Require a reply to every such request, in request order, and report
> errors in the reply payload, using the virtio-gpu response header type
> where there is one.
> 
> Reviewed-by: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>
> Signed-off-by: Marc-André Lureau <marcandre.lureau@redhat.com>
> ---
>   docs/interop/vhost-user-gpu.rst | 13 +++++++++++++
>   1 file changed, 13 insertions(+)
> 
> diff --git a/docs/interop/vhost-user-gpu.rst b/docs/interop/vhost-user-gpu.rst
> index 19836499044a..db9d75149b7d 100644
> --- a/docs/interop/vhost-user-gpu.rst
> +++ b/docs/interop/vhost-user-gpu.rst
> @@ -204,6 +204,19 @@ requests sent before the stop may still arrive after it. The back-end
>   must consume and discard them, so they are not taken for the replies to
>   later requests.
>   
> +Replies
> +-------
> +
> +The front-end must reply to every request that has a reply payload,
> +even when the request is invalid, since the back-end may wait for it.
> +The reply has the same request type, the reply flag set, and the reply
> +payload documented for the request. Replies are sent in the order of
> +the requests.
> +
> +Errors are reported in the reply payload when it allows it. For a
> +virtio-gpu response structure, the ``type`` field of its header is set
> +to one of the ``VIRTIO_GPU_RESP_ERR_*`` values.
> +

This new reply contract exposes an existing frontend limitation. 
vhost_user_gpu_send_msg() ignores the result of a nonblocking write. 
Under backpressure, a pipelining peer can receive a truncated reply or 
no reply, even for a valid request. This also gives patch 4 a concrete 
case where the tail never arrives.

That is a front-end implementation bug, not a flaw in the specification.

Regards,
Akihiko Odaki

>   Message types
>   -------------
>   
> 

